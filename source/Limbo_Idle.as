package
{
   import net.flashpunk.FP;
   import net.flashpunk.World;
   import net.flashpunk.utils.Input;
   
   public class Limbo_Idle extends World
   {
      
      public function Limbo_Idle()
      {
         super();
         FP.screen.color = 16777215;
         var st:Startext = new Startext("*d0d0d0移动即可开始",300,300);
         st.x -= st.width / 2;
         st.y -= st.height / 2;
         add(st);
      }
      
      override public function update() : void
      {
         if(Input.pressed("L") || Input.pressed("R") || Input.pressed("JUMP") || Input.pressed("DIG"))
         {
            Uni.clear();
            Transition.nextWorld = new Limbo_Menu_First();
            Transition.whiteaccel = 0.1;
         }
         super.update();
         Transition.update();
      }
      
      override public function render() : void
      {
         super.render();
         Transition.render();
      }
   }
}
