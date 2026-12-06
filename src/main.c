/*
    Main file
*/
#include <stdio.h>
#include <stdlib.h>
#include "arena.h"
#include "raylib.h"

#define WINDOW_SIZE 500
#define FRAME_RATE 60


int main(void) 
{
    InitWindow(WINDOW_SIZE, WINDOW_SIZE, "Fluerox");

    SetTargetFPS(FRAME_RATE);

    while (!WindowShouldClose())
    {
        BeginDrawing();
            ClearBackground(RAYWHITE);
            DrawText("Fox", 100, 100, 20, LIGHTGRAY);
        EndDrawing();
    }

    CloseWindow();

    return 0;
}