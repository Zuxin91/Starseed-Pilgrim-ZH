package
{
   import flash.geom.Point;
   import flash.utils.ByteArray;
   import net.flashpunk.FP;
   import net.flashpunk.World;
   
   public class Limbo_Menu extends World
   {
      
      private static const LVLMENU:Class = Limbo_Menu_LVLMENU;
      
      private var farmer:Farmer;
      
      private var theend:Boolean = false;
      
      private var c:Point = new Point();
      
      private var target:Point = new Point();
      
      private var center:Point = new Point(300,300);
      
      public function Limbo_Menu(theend:Boolean = false)
      {
         super();
         this.theend = theend;
      }
      
      override public function begin() : void
      {
         var X:int = 0;
         var Y:int = 0;
         Transition.white = 1;
         Farmer.seed_start_queue = [];
         this.farmer = new Farmer(288,960 - 360);
         add(this.farmer);
         add(BBoss.getInstance(true));
         trace("New MENU:" + BBoss.boss.identity);
         add(DustDaddy.getThis());
         add(BlankDaddy.getThis());
         Limbo.portalreset = true;
         Limbo.portalnumber = 0;
         Limbo.portalInit(0);
         FP.setCamera(0,this.farmer.y - 288 + 8);
         this.c = new Point(0,this.farmer.y - 288 + 8);
         this.target = new Point(0,this.farmer.y - 288 + 8);
         this.draw_level();
         add(new Startext("*000000警告：",264,336 - 360));
         add(new Startext("*000000一切",264 - 4,336 - 360 + 48));
         add(new Startext("都将",264,336 - 360 + 48 + 12));
         add(new Startext("  消逝",264,336 - 360 + 48 + 36));
         add(new Startext(" 永远。",264,336 - 360 + 48 + 48));
         add(new Startext("游戏制作：droqen",48 + 24,600 - 24));
         add(new Startext(" alexander martin",48 + 24,600 - 12));
         add(new Startext("美术设计：renton",24 + 360,624));
         add(new Startext(" mert batirbaygil",24 + 360,624 + 12));
         add(new Startext("声音设计：",36 + 180,660 + 48 + 24));
         add(new Startext(" ryan roth",36 + 180,660 + 60 + 24));
         if(this.theend)
         {
            Uni.HOMEENDING = true;
            if(Transition.white >= 1)
            {
               Transition.white = 0.9999;
            }
            if(Transition.black >= 1)
            {
               Transition.black = 0.9999;
            }
            X = 144 + 8;
            Y = 888 - 24 * 5 - 240;
            add(new Startext("*000000" + "                  U",X,Y - 72 - 36));
            add(new Startext("这破碎的归隐之地，曾只属于我们：",X,Y - 72));
            add(new Startext("远离我们所爱的世界，在此流放。",X,Y - 60));
            add(new Startext("*000000" + "攀入黑暗；    寻得你的终局。",X,Y - 48));
            X = 144 * 2 + 8;
            Y = 888 - 24;
            add(new Startext("    坠入那迎接你的臂弯",X,Y - 60));
            add(new Startext("    坠入往昔的梦与回忆；",X,Y - 48));
            add(new Startext("*000000D",X,Y - 36));
            add(new Startext("*000000" + "    那里已空无一物",X,Y - 36));
            add(new Startext("*000000" + "    唯有对画中之境的爱。",X,Y - 24));
         }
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
                  tile.@y -= 360;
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
         if(this.farmer.floor && this.farmer.v.y >= 0 || this.farmer.cam_force_follow)
         {
            this.target = new Point(0,this.farmer.y + 12 - this.center.y);
         }
         this.c.y = FP.approach(this.c.y,this.target.y,Math.max(Math.abs(this.c.y - this.target.y) * 0.05,0.5));
         if(Math.abs(this.c.y - this.target.y) < 0.5)
         {
            this.c.y = this.target.y;
         }
         FP.camera = new Point(0,int(this.c.y));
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
