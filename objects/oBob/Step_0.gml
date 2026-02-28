<<<<<<< Updated upstream
iX = keyboard_check(ord("D")) - keyboard_check(ord("A"));
iY = keyboard_check(ord("W")) - keyboard_check(ord("S"));
x += iX * speed;
y -= iY * speed;
=======
x_speed = 0;

y_speed += grav;
if keyboard_check(vk_right) { 

    x_speed = movement_speed;

} else if keyboard_check(vk_left) { 

    x_speed = -movement_speed;

}
x += x_speed; 

y += y_speed;
>>>>>>> Stashed changes
