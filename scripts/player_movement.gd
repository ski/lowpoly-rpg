extends CharacterBody3D

const SPEED = 5.0

func _physics_process(delta: float) -> void:
    """
    Handles physical movement every tick.
    Translates WASD input onto a 45-degree rotated plane to match the isometric camera angle.
    Camera is rotated 45 degrees around Y, so input requires an equal negative rotation to map up to "forward-right".
    """
    var input_dir = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
    
    # Rotate input 45 degrees to align with the camera's isometric view
    var rotated_input = input_dir.rotated(-PI / 4.0)
    var direction = Vector3(rotated_input.x, 0, rotated_input.y)
    
    if direction:
        velocity.x = direction.x * SPEED
        velocity.z = direction.z * SPEED
    else:
        velocity.x = move_toward(velocity.x, 0, SPEED)
        velocity.z = move_toward(velocity.z, 0, SPEED)

    move_and_slide()
