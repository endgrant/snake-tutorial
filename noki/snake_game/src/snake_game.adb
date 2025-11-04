with Noki;
with GNAT.OS_Lib;


procedure Snake_Game is
   package N renames Noki;
   use N;

   type Game_State_T is (Welcome, Play, Game_Over, Undefined);
   Game_State: Game_State_T := Welcome;

   Input_Task: N.Input_Task_T;
begin
   loop
   exit when Input_Cmd.Get = Quit;

   N.Clear_Screen;

      case Game_State is
         when Welcome =>
            N.Log("Welcome to Snakotron!");
            Log ("Press Enter/Space to play, Q/Esc to quit");
            if Input_Cmd.Get = Enter then
               Game_State := Play;
               Input_Cmd.Reset;
            end if;
         when Play =>
            N.Log("We are playing.");
            Game_State := Game_Over;
         when Game_Over =>
            Log ("Game Over!");
            Log ("Press Enter/Space to replay");
            if Input_Cmd.Get = Enter then
               Game_State := Play;
               Input_Cmd.Reset;
            end if;
         when others =>
            N.Log("Press Ctrl+C to abort program!");
      end case;

      delay 1.0;
   end loop;

   GNAT.OS_Lib.OS_Exit(0);
end Snake_Game;
