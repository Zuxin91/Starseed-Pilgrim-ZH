package
{
   import flash.geom.Point;
   import flash.utils.ByteArray;
   import net.flashpunk.FP;
   import net.flashpunk.World;
   
   public class Limbo_Menu_First extends World
   {
      
      private static const LVLMENU:Class = Limbo_Menu_First_LVLMENU;
      
      private var farmer:Farmer;
      
      private var c:Point = new Point();
      
      private var target:Point = new Point();
      
      private var center:Point = new Point(300,300);
      
      public function Limbo_Menu_First()
      {
         super();
      }
      
      override public function begin() : void
      {
         Uni.NEWGAME = true;
         Transition.white = 1;
         BBoss_Home.clearSaveForSure = true;
         BBoss_Home.clearSave();
         add(BBoss.getInstance(true));
         Farmer.seed_start_queue = [];
         this.farmer = new Farmer(288,120);
         add(this.farmer);
         Farmer.seed_count = 10;
         Limbo.setfarmer(this.farmer);
         trace("New MENU:" + BBoss.boss.identity);
         add(DustDaddy.getThis(true));
         add(BlankDaddy.getThis(true));
         Limbo.portalnumber = 0;
         Limbo.portalInit(0);
         FP.resetCamera();
         this.draw_level();
         add(new Startext("*000000星种朝圣者，*6d8190天空正在死去",232,72 - 12));
         add(new Startext("牵起它的手，",432,72 + 12));
         add(new Startext("带它一起飞翔",432,72 + 24));
         add(new Startext("   U   跳跃",72 - 16,72 + 12));
         add(new Startext(" L  R",72 - 12,72 + 24));
         add(new Startext("移动与挖掘",72 + 40,72 + 24));
         add(new Startext("   D   向下挖掘",72 - 16,72 + 36));
         for(var i:int = 0; i < 4; i++)
         {
            if(i < 3)
            {
               add(new Startext("L",144 + 2,216 + 6 + i * 24));
               add(new Startext("L",360 + 2,216 + 6 + i * 24));
               add(new Startext("R",216 + 13,216 + 6 + i * 24));
               add(new Startext("R",432 + 13,216 + 6 + i * 24));
            }
            add(new Startext("D",360 + 8 + i * 24,120 + 12));
         }
         add(new Startext("*000000星种朝圣者，*6d8190",264,408 - 12));
         add(new Startext("天空在哭泣",270,408));
         add(new Startext("擦干它的眼泪，",258,408 + 24));
         add(new Startext("才知你在说谎",264,408 + 36));
         add(new Startext("      游戏制作：droqen",192,444 + 24));
         add(new Startext("       美术设计：renton",192,444 + 36));
         add(new Startext("      音效设计：ryan roth",192,444 + 48));
      }
      
      private function draw_level() : void
      {
         var i:int = 0;
         var j:int = 0;
         var b:Block = null;
         var tile:XML = null;
         var bid:int = 0;
         var args:String = null;
         var source:Class = LVLMENU;
         var file:ByteArray = new source();
         var level:XML = XML(file.readUTFBytes(file.length));
         var lw:int = level.width / 24;
         var lh:int = level.height / 24;
         if(Boolean(level.tiles))
         {
            for each(tile in level.tiles[0].tile)
            {
               if(!(tile.@x / 24 >= lw || tile.@y / 24 >= lh))
               {
                  bid = tile.@tx / 24;
                  args = "0";
                  switch(bid)
                  {
                     case 3:
                        args = "-1";
                        break;
                     case 5:
                        args = String(int(6 + Math.random() * 6));
                        bid = 10;
                  }
                  Block.loadString(bid + "," + tile.@x / 24 + "," + tile.@y / 24 + "," + "2," + args);
               }
            }
         }
         j = -1;
         i = -1;
         while(i < lw + 1)
         {
            b = BBoss.add(BlockRock,i,j);
            i++;
         }
         j = lh;
         i = -1;
         while(i < lw + 1)
         {
            b = BBoss.add(BlockRock,i,j);
            i++;
         }
         i = -1;
         j = 0;
         while(j < lh)
         {
            b = BBoss.add(BlockRock,i,j);
            j++;
         }
         i = lw;
         j = 0;
         while(j < lh)
         {
            b = BBoss.add(BlockRock,i,j);
            j++;
         }
      }
      
      override public function update() : void
      {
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
