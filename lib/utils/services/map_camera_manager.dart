import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

/// Global manager to handle all map camera operations safely
/// Prevents channel conflicts between multiple map instances
class MapCameraManager {
  static final MapCameraManager _instance = MapCameraManager._internal();
  factory MapCameraManager() => _instance;
  MapCameraManager._internal();

  final Map<String, GoogleMapController> _controllers = {};
  final Map<String, bool> _animationStates = {};
  Timer? _debounceTimer;
  
  /// Register a map controller with a unique ID
  void registerController(String id, GoogleMapController controller) {
    debugPrint('📍 Registering map controller: $id');
    _controllers[id] = controller;
    _animationStates[id] = false;
  }

  /// Unregister a map controller
  void unregisterController(String id) {
    debugPrint('📍 Unregistering map controller: $id');
    _controllers.remove(id);
    _animationStates.remove(id);
  }

  /// Safely animate camera for a specific map controller
  Future<void> safeAnimateCamera(
    String controllerId, 
    CameraUpdate cameraUpdate, {
    String? operation,
    Duration? debounce,
  }) async {
    // Debounce rapid camera operations
    if (debounce != null) {
      _debounceTimer?.cancel();
      final completer = Completer<void>();
      _debounceTimer = Timer(debounce, () => _performAnimation(controllerId, cameraUpdate, operation, completer));
      return completer.future;
    } else {
      final completer = Completer<void>();
      _performAnimation(controllerId, cameraUpdate, operation, completer);
      return completer.future;
    }
  }

  void _performAnimation(
    String controllerId, 
    CameraUpdate cameraUpdate, 
    String? operation,
    Completer<void> completer,
  ) async {
    final controller = _controllers[controllerId];
    final isAnimating = _animationStates[controllerId] ?? false;

    if (controller == null) {
      debugPrint('❌ Controller not found for ID: $controllerId');
      completer.complete();
      return;
    }

    if (isAnimating) {
      debugPrint('⚠️ Animation already in progress for $controllerId, skipping');
      completer.complete();
      return;
    }

    _animationStates[controllerId] = true;

    try {
      await controller.animateCamera(cameraUpdate);
      debugPrint('✅ Camera animation successful for $controllerId${operation != null ? ' ($operation)' : ''}');
    } catch (e) {
      debugPrint('❌ Camera animation failed for $controllerId${operation != null ? ' ($operation)' : ''}: $e');
      
      // Try a simple fallback
      try {
        await Future.delayed(const Duration(milliseconds: 100));
        await controller.animateCamera(CameraUpdate.zoomTo(12));
        debugPrint('✅ Fallback animation successful for $controllerId');
      } catch (fallbackError) {
        debugPrint('❌ Fallback animation failed for $controllerId: $fallbackError');
      }
    } finally {
      _animationStates[controllerId] = false;
      completer.complete();
    }
  }

  /// Check if a controller is currently animating
  bool isAnimating(String controllerId) {
    return _animationStates[controllerId] ?? false;
  }

  /// Get all registered controller IDs
  List<String> getRegisteredControllers() {
    return _controllers.keys.toList();
  }

  /// Dispose all controllers (for app cleanup)
  void disposeAll() {
    debugPrint('📍 Disposing all map controllers');
    for (var controller in _controllers.values) {
      try {
        controller.dispose();
      } catch (e) {
        debugPrint('⚠️ Error disposing controller: $e');
      }
    }
    _controllers.clear();
    _animationStates.clear();
    _debounceTimer?.cancel();
  }
}
