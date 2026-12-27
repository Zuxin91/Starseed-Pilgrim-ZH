package
{
   import com.gskinner.utils.Rndm;
   import flash.geom.Point;
   import flash.utils.ByteArray;
   import net.flashpunk.FP;
   import net.flashpunk.World;
   import net.flashpunk.graphics.Image;
   import net.flashpunk.utils.*;
   
   public class Limbo extends World
   {
      
      private static var staticfarmer:Farmer;
      
      private static var hometext1:Startext;
      
      private static var hometext2:Startext;
      
      private static var seedtext:Startext;
      
      public static var portalreset:Boolean = false;
      
      private static var _previousportalnumber:int = 0;
      
      private static var _portalnumber:int = 0;
      
      private static const ISL01:Class = Limbo_ISL01;
      
      private static const ISL02:Class = Limbo_ISL02;
      
      private static const ISL03:Class = Limbo_ISL03;
      
      private static const ISL04:Class = Limbo_ISL04;
      
      private static const ISL05:Class = Limbo_ISL05;
      
      private static const ISL06:Class = Limbo_ISL06;
      
      private static const ISL07:Class = Limbo_ISL07;
      
      private static const ISL08:Class = Limbo_ISL08;
      
      private static const ISL09:Class = Limbo_ISL09;
      
      private static const ISL00:Class = Limbo_ISL00;
      
      private static const ISLEND:Class = Limbo_ISLEND;
      
      private static const ISLANDS:Array = new Array(ISL01,ISL02,ISL05,ISL08,ISL03,ISL04,ISL06,ISL07,ISL09,ISLEND);
      
      private const ox:int = 6;
      
      private const oy:int = 6;
      
      private var px:int = 6;
      
      private var py:int = 5;
      
      public var home:Boolean = true;
      
      public var debugid:int;
      
      private var farmer:Farmer;
      
      private var portalxys:Array = [new Point(this.px,this.py),null,null,null,null,null,null,null,null,null,null];
      
      private var c:Point;
      
      private var target:Point;
      
      private var center:Point = new Point(300,300);
      
      public var instacam:Boolean = true;
      
      public function Limbo(home:Boolean = true, debugid:int = -1)
      {
         super();
         this.home = home;
         this.debugid = debugid;
         if(home)
         {
            Block.BTYPE = BlockDirt;
            Block.SPEED = 1;
            Farmer.maxseeds = 3;
         }
         else
         {
            Treasure.darkLockChance = 0.05;
         }
      }
      
      public static function get portalnumber() : int
      {
         return _portalnumber;
      }
      
      public static function set portalnumber(pn:int) : void
      {
         if(_portalnumber != pn)
         {
            trace("portal# " + pn);
            _previousportalnumber = _portalnumber;
            _portalnumber = pn;
            if(Boolean(staticfarmer))
            {
               staticfarmer.resprite(_portalnumber);
            }
            BBoss_Home.SAVEPORTALNUMBER();
         }
      }
      
      public static function portalInit(portal:int) : void
      {
         Block.BTYPE = BlockDirt;
         Block.SPEED = 1;
         Farmer.maxseeds = 3;
         Block.DSPEED = 1;
         Block.DPOWER = 1;
         Block.DDENSITY = 1;
         Block.DSPREAD_MIN = 0;
         Block.DSPREAD_MAX = 0;
         Farmer.seed_start_queue = new Array(Seed.PINK,Seed.ORANGE,Seed.GREEN);
         trace("INIT: " + portal);
         switch(portal)
         {
            case 0:
               break;
            case 1:
               Block.BTYPE = BlockAct;
               bss(1.35,1.5,1.35,0,0);
               break;
            case 2:
               Block.BTYPE = BlockVine;
               bss(1.5,1.75,1.2,-5,6);
               Farmer.maxseeds = 5;
               break;
            case 3:
               Block.BTYPE = BlockWill;
               bss(1.75,1.1,1,-3,12);
               break;
            case 4:
               Block.BTYPE = BlockBalk;
               bss(1.5,1.5,1.35,2,4);
               break;
            case 5:
               Block.BTYPE = BlockHate;
               bss(1.8,1.8,1.5,-2,3);
               break;
            case 6:
               Block.BTYPE = BlockCalm;
               bss(1.35,1.8,1.35,-3,4);
               Farmer.maxseeds = 2;
               Farmer.seed_start_queue = new Array(Seed.BABY,Seed.PINK);
               break;
            case 7:
               Block.BTYPE = BlockFury;
               bss(3.14,3.14,1.35,-5,6);
               break;
            case 8:
               Block.BTYPE = BlockDeath;
               bss(1.8,1.8,1.8,12,55);
               break;
            case 9:
               Block.BTYPE = BlockLove;
               bss(2.4,2.6,0.65,2,12);
               Farmer.maxseeds = 1;
               Farmer.seed_start_queue = new Array(Seed.PINK);
         }
         trace(Block.SPEED,Block.DSPEED,Block.DDENSITY,Block.DSPREAD_MIN,Block.DSPREAD_MAX);
      }
      
      private static function bss(spd:Number, dspd:Number, dden:Number, dsmin:int, dsmax:int) : void
      {
         Block.SPEED = spd;
         Block.DSPEED = dspd;
         Block.DPOWER = 1;
         Block.DDENSITY = dden;
         Block.DSPREAD_MIN = dsmin;
         Block.DSPREAD_MAX = dsmax;
      }
      
      public static function addFarmer() : void
      {
         var w:World = FP.world;
         if(Boolean(w))
         {
            if(w is Limbo)
            {
               (w as Limbo).addFarmer();
            }
         }
      }
      
      public static function setfarmer(f:Farmer) : void
      {
         staticfarmer = f;
      }
      
      public static function getfarmer() : Farmer
      {
         return staticfarmer;
      }
      
      public static function changeController(val:int) : void
      {
         if(!seedtext || !hometext1 || !hometext2)
         {
            return;
         }
         switch(Uni.CONTROLLERMODE)
         {
            case 0:
               seedtext.text = "*d0d0d0   轻触 *" + Startext.DEFAULTS + "space*d0d0d0 让种子生长   ";
               hometext1.text = "*ffffff你永远以家为归途";
               hometext2.text = "*ffffff 按住 h，便会迷失归途";
               break;
            case 1:
               seedtext.text = "*d0d0d0   轻触 *" + Startext.DEFAULTS + "x*d0d0d0 让种子生长   ";
               hometext1.text = "*ffffff你永远以家为归途";
               hometext2.text = "*ffffff 按住 start，便会迷失归途";
               break;
            case 2:
               seedtext.text = "*d0d0d0   轻触 *" + Startext.DEFAULTS + "2*d0d0d0 让种子生长   ";
               hometext1.text = "*ffffff你永远以家为归途";
               hometext2.text = "*ffffff 按住 minus，便会迷失归途";
         }
      }
      
      public static function flip(f:Boolean) : void
      {
         if(f)
         {
            Noise.hatetickSTOPALL();
         }
         if(!seedtext)
         {
            seedtext = new Startext("*d0d0d0   轻触 *" + Startext.DEFAULTS + "space*d0d0d0 让种子生长   ",24 * 2 + 8,12 * 0);
         }
         if(!hometext1)
         {
            hometext1 = new Startext("*ffffff你永远以家为归途",24 * 2 + 8,12 * 28);
         }
         if(!hometext2)
         {
            hometext2 = new Startext("*ffffff 按住 h，便会迷失归途",24 * 2 + 8,12 * 28 + 12);
         }
         if(f)
         {
            (hometext1.graphic as Image).color = 16777215;
            (hometext2.graphic as Image).color = 16777215;
            seedtext.visible = false;
         }
         else
         {
            (hometext1.graphic as Image).color = 13684944;
            (hometext2.graphic as Image).color = 13684944;
            seedtext.visible = true;
         }
         changeController(Uni.CONTROLLERMODE);
      }
      
      public function addFarmer() : void
      {
         var a:Array = [];
         getClass(Farmer,a);
         removeList(a);
         if(BBoss.isHome)
         {
            this.px = this.portalxys[Limbo.portalnumber].x;
            this.py = this.portalxys[Limbo.portalnumber].y;
         }
         else
         {
            this.px = 6;
            this.py = 5 + 1;
         }
         Limbo.staticfarmer = this.farmer = new Farmer(this.px * 24,(this.py - (Uni.NEWGAME ? 2 : 1)) * 24,Limbo.portalnumber);
         add(this.farmer);
      }
      
      override public function begin() : void
      {
         var i:int = 0;
         var j:int = 0;
         var ij:int = 0;
         var b:Block = null;
         var X:int = 0;
         var Y:int = 0;
         var firstportal:Block = null;
         var osin:Block = null;
         Noise.hatetickSTOP();
         if(Boolean(Transition.black))
         {
            Transition.black = 1;
         }
         else
         {
            Transition.white = 1;
         }
         add(DustDaddy.getThis(true));
         add(BlankDaddy.getThis(true));
         if(this.home)
         {
            add(BBoss.getInstance(true,true));
            trace("New HOME:" + BBoss.boss.identity);
            BBoss.add(BlockDirt,this.ox,this.oy - 1);
            (BBoss.getInstance() as BBoss_Home).load();
            if(Uni.HOMEENDING)
            {
               portalnumber = 10;
               portalInit(portalnumber);
            }
            else if(portalreset)
            {
               portalnumber = 0;
               portalInit(0);
               portalreset = false;
            }
            BBoss.del(this.ox,this.oy - 1);
            if(Uni.NEWGAME)
            {
               for(X = 0; X <= 6; X++)
               {
                  for(Y = 0; Y <= 7; Y++)
                  {
                     switch(X * 10 + Y)
                     {
                        case 0:
                        case 1:
                        case 10:
                        case 30:
                        case 40:
                        case 41:
                        case 50:
                        case 51:
                        case 52:
                        case 53:
                        case 54:
                        case 55:
                        case 56:
                        case 60:
                        case 61:
                        case 62:
                           b = BBoss.add(BlockLove,this.ox - 3 + X,this.oy - Y - 1,2,null,[-1]);
                           if(Boolean(b))
                           {
                              b.growtime = -1;
                           }
                     }
                  }
               }
            }
            this.loadhub();
            for(i = -3; i <= 3; i++)
            {
               for(j = 0; j <= 6; j++)
               {
                  ij = i * 10 + j;
                  switch(ij)
                  {
                     case 0:
                        BBoss.add(BlockPortal,i + this.ox,j + this.oy,0,null,[0]);
                        firstportal = BBoss.find(i + this.ox,j + this.ox);
                        if(Boolean(firstportal) && firstportal is BlockPortal)
                        {
                           (firstportal as BlockPortal).lit = Uni.MYSTARS[0];
                        }
                        break;
                     default:
                        BBoss.add(BlockRock,i + this.ox,j + this.oy,2,null,[-1]);
                  }
               }
            }
         }
         else
         {
            add(BBoss.getInstance(true,false));
            trace("New WRLD:" + BBoss.boss.identity);
            if(Limbo.portalnumber == 0)
            {
               if(Uni.IGF_PAVILION_DEMO)
               {
                  osin = BBoss.add(BlockDeath,6 + 6,-8 + 6);
               }
               else
               {
                  osin = BBoss.add(BlockDeath,6,-8);
               }
               osin.invinc = false;
               osin.embed = new Treasure(osin,1);
            }
            for(i = -3; i <= 3; i++)
            {
               for(j = 0; j <= 6; j++)
               {
                  ij = i * 10 + j;
                  switch(ij)
                  {
                     case 6:
                        osin = BBoss.add(BlockDeath,i + this.ox,j + this.oy);
                        osin.invinc = true;
                        osin.embed = new Treasure(osin,-1);
                        break;
                     default:
                        BBoss.add(BlockDirt,i + this.ox,j + this.oy,2,null,[-1]);
                  }
               }
            }
            flip(false);
            if(Boolean(hometext1) && Boolean(hometext1.world))
            {
               hometext1.world.remove(hometext1);
            }
            if(Boolean(hometext2) && Boolean(hometext2.world))
            {
               hometext2.world.remove(hometext2);
            }
            if(Boolean(seedtext) && Boolean(seedtext.world))
            {
               seedtext.world.remove(seedtext);
            }
            add(hometext1);
            add(hometext2);
            if(Limbo.portalnumber == 0)
            {
               add(seedtext);
            }
         }
         this.addFarmer();
         this.c = new Point(FP.camera.x,FP.camera.y);
         this.target = new Point(FP.camera.x,FP.camera.y);
         if(this.debugid >= 0)
         {
            BBoss.replace(BlockDeath,0 + this.ox,0 + this.oy);
            for(i = -30; i <= 30; i++)
            {
               for(j = -30; j <= 30; j++)
               {
                  if(i != 0 || j != -1)
                  {
                     if(Math.random() > Math.abs(i) / 30 + Math.abs(j) / 30)
                     {
                        BBoss.add(BlockDirt,i + this.ox,j + this.oy,2,null,[-1]);
                     }
                  }
               }
            }
         }
         Uni.NEWGAME = false;
         if(Uni.HOMEENDING)
         {
            Uni.cleanwipe();
         }
      }
      
      private function addText(t:Startext) : void
      {
         BBoss.accessGrid(Math.floor(t.x / BBoss.GRID_PX_SIZE),Math.floor(t.y / BBoss.GRID_PX_SIZE)).addText(t);
      }
      
      private function loadhub() : void
      {
         var stx:int = 0;
         var sty:int = 0;
         var c:String = null;
         if(Uni.HUBSEED < 0)
         {
            Uni.HUBSEED = Math.random() * int.MAX_VALUE;
         }
         var r:Rndm = new Rndm(Uni.HUBSEED);
         Uni.CHECK_HOMECOMPLETE();
         var order:Array = new Array(0,1,2,3,4,5,6,7,8);
         var X:Vector.<int> = new Vector.<int>(11,true);
         var Y:Vector.<int> = new Vector.<int>(11,true);
         X[0] = Y[0] = 0;
         this.draw_island(X[1] = -1,Y[1] = -1,order.shift());
         if(!Uni.JUST_THE_DEMO)
         {
            if(order.length >= 3)
            {
               this.draw_island(X[2] = 2 + r.bit(),Y[2] = 0 + r.bit(),order.shift());
               this.draw_island(X[3] = 0 + r.bit(),Y[3] = -3 + r.bit(),order.shift());
               this.draw_island(X[4] = -1 + r.bit(),Y[4] = 2 + r.bit(),order.shift());
            }
            if(order.length >= 5)
            {
               this.draw_island(X[5] = 3 + r.bit(),Y[5] = -3 + r.bit(),order.shift());
               this.draw_island(X[6] = -2 + r.bit(),Y[6] = -5 + r.bit(),order.shift());
               this.draw_island(X[7] = -4 + r.bit(),Y[7] = -2 + r.bit(),order.shift());
               this.draw_island(X[8] = -4 + r.bit(),Y[8] = 2 + r.bit(),order.shift());
               this.draw_island(X[9] = 3 + r.bit(),Y[9] = 3 + r.bit(),order.shift());
            }
            this.draw_island(X[10] = -5,Y[10] = -5,9);
         }
         var DEFAULTC:String = "*" + Startext.DEFAULTS;
         var SOLVEDC:String = "*333333";
         c = DEFAULTC;
         stx = 72 + 16;
         sty = -60 - 36;
         if(Boolean(Uni.MYSTARS[0]))
         {
            c = SOLVEDC;
            this.addText(new Startext(c + "星种朝圣者，",stx - 24,sty - 48));
            this.addText(new Startext(c + "我碎了我们的心，",stx,sty - 36));
            this.addText(new Startext(c + "只为让这片天",stx,sty - 24));
            this.addText(new Startext(c + "不致分崩离析",stx,sty - 12));
         }
         this.addText(new Startext(c + "失即是得，",stx,sty + 12));
         this.addText(new Startext(c + "无人能够估量",stx,sty + 24));
         this.addText(new Startext(c + "唯有破碎的心",stx - 24,sty + 36));
         this.addText(new Startext(c + "结出" + SOLVEDC + "星种宝藏",stx - 24,sty + 48));
         this.addText(new Startext(DEFAULTC + "D",152,128));
         c = DEFAULTC;
         stx = X[1] * 16 * 24 - 88;
         sty = Y[1] * 16 * 24 - 156 - 24;
         if(Boolean(Uni.MYSTARS[1]))
         {
            c = SOLVEDC;
            this.addText(new Startext(c + "我心中的众生，",stx - 32,sty - 48));
            this.addText(new Startext(c + "我们天穹的裂痕，",stx - 24,sty - 36));
            this.addText(new Startext(c + "还有那些未逝之人",stx - 16,sty - 24));
            this.addText(new Startext(c + "却早已注定要死：",stx - 8,sty - 12));
         }
         this.addText(new Startext(c + "我起身去平息",stx,sty + 12));
         this.addText(new Startext(c + "那我不肯认的宿命；",stx + 8,sty + 24));
         this.addText(new Startext(c + "我想起一位天使",stx + 16,sty + 36));
         this.addText(new Startext(c + "便知我必将飞翔",stx + 24,sty + 48));
         if(Uni.JUST_THE_DEMO)
         {
            stx = 72 - 8;
            sty = -60 + 24 * 16;
            this.addText(new Startext(c + "  朝圣者，请记住",stx,sty));
            this.addText(new Startext("*000000" + " 这个世界只是试玩；",stx,sty + 12));
            this.addText(new Startext(c + "你终会走到它的尽头。",stx,sty + 24));
            return;
         }
         c = DEFAULTC;
         stx = X[2] * 16 * 24 - 88;
         sty = Y[2] * 16 * 24 - 156 - 24;
         if(Boolean(Uni.MYSTARS[2]))
         {
            c = SOLVEDC;
         }
         this.addText(new Startext(c + "我张开双臂",stx,sty - 48));
         this.addText(new Startext(c + "    向天际飞去",stx,sty - 36));
         this.addText(new Startext(c + "我曾触到云端",stx,sty - 24));
         this.addText(new Startext(c + "却失去了大地；",stx,sty - 12));
         if(Boolean(Uni.MYSTARS[2]))
         {
            this.addText(new Startext(c + "我伸手摘星",stx,sty + 12));
            this.addText(new Startext(c + "星辰也向我伸手；",stx,sty + 24));
            this.addText(new Startext(c + "我却伸得太远",stx,sty + 36));
            this.addText(new Startext(c + "    尝到了黑暗的滋味。",stx,sty + 48));
         }
         c = DEFAULTC;
         stx = X[3] * 16 * 24 - 24 * 3;
         sty = Y[3] * 16 * 24 - 24 * 8.5;
         if(Boolean(Uni.MYSTARS[3]))
         {
            c = SOLVEDC;
            this.addText(new Startext(c + "  向其中一人",stx,sty + 36));
            this.addText(new Startext(c + "我愿借出我们的心",stx + 8,sty + 48 + 12));
            this.addText(new Startext(c + "  为救它的蔚蓝",stx + 9 * 24,sty + 36));
            this.addText(new Startext(c + "我愿写下我们的终章",stx - 8 + 9 * 24,sty + 48 + 12));
         }
         this.addText(new Startext(c + "危难之时",stx - 24,sty + 12));
         this.addText(new Startext(c + " 我们彼此离散",stx,sty + 24));
         this.addText(new Startext(c + "    我们打碎了天空",stx + 9 * 24,sty + 12));
         this.addText(new Startext(c + "   却再也不会重演。",stx + 9 * 24,sty + 24));
         c = DEFAULTC;
         stx = X[4] * 16 * 24 - 200 - 8;
         sty = Y[4] * 16 * 24 - 12 * 6;
         if(Boolean(Uni.MYSTARS[4]))
         {
            c = SOLVEDC;
         }
         this.addText(new Startext(c + "  身陷泥沼",stx,sty - 48));
         this.addText(new Startext(c + " 在寂静中沉沦，",stx,sty - 36));
         this.addText(new Startext(c + "我闭上双眼",stx,sty - 24));
         this.addText(new Startext(c + "任黑暗蔓延",stx,sty - 12));
         if(Boolean(Uni.MYSTARS[4]))
         {
            this.addText(new Startext(c + "英雄仍在战斗，",stx,sty + 12));
            this.addText(new Startext(c + "否认自己将死；",stx,sty + 24));
            this.addText(new Startext(c + "懦夫",stx,sty + 36));
            this.addText(new Startext(c + "不敢",stx,sty + 48));
            this.addText(new Startext(c + "回首",stx,sty + 60));
            this.addText(new Startext(c + "张望",stx,sty + 72));
         }
         c = DEFAULTC;
         stx = X[5] * 16 * 24 - 24 * 7;
         sty = Y[5] * 16 * 24 - 36;
         if(Boolean(Uni.MYSTARS[5]))
         {
            c = SOLVEDC;
         }
         this.addText(new Startext(c + "我坠入",stx + 76,sty + 0));
         this.addText(new Startext(c + "暮色",stx + 152,sty + 0));
         this.addText(new Startext(c + "我的梦化作",stx + 52,sty + 12));
         this.addText(new Startext(c + "尘埃",stx + 152,sty + 12));
         this.addText(new Startext(c + "被飞鸟与",stx + 64,sty + 24));
         this.addText(new Startext(c + "天空，",stx + 152,sty + 24));
         this.addText(new Startext(c + "遗弃",stx + 152,sty + 36));
         if(Boolean(Uni.MYSTARS[5]))
         {
            stx += 24 * 12 + 8;
            sty += 24 * 6;
            this.addText(new Startext(c + "我们曾是尘埃",stx,sty + 0));
            this.addText(new Startext(c + "我们的梦化作暮色",stx,sty + 12));
            this.addText(new Startext(c + "飞鸟与天空",stx,sty + 24));
            this.addText(new Startext(c + "遗弃了我们",stx,sty + 36));
            this.addText(new Startext(c + "一如我们早已知晓。",stx,sty + 60));
         }
         c = DEFAULTC;
         stx = X[6] * 16 * 24 - 8 * 6;
         sty = Y[6] * 16 * 24 - 12 * 9;
         if(Boolean(Uni.MYSTARS[6]))
         {
            c = SOLVEDC;
            this.addText(new Startext(c + "寂静  给了我们时间  去思考。",stx - 28,sty - 24));
         }
         c = DEFAULTC;
         stx = X[7] * 16 * 24 - 192 - 16;
         sty = Y[7] * 16 * 24 - 120;
         if(Boolean(Uni.MYSTARS[7]))
         {
            c = SOLVEDC;
         }
         this.addText(new Startext(c + "无疑，我",stx,sty - 48));
         this.addText(new Startext(c + "曾追逐天空",stx,sty - 36));
         this.addText(new Startext(c + "却未曾想过",stx,sty - 24));
         this.addText(new Startext(c + "究竟为何",stx,sty - 12));
         if(Boolean(Uni.MYSTARS[7]))
         {
            stx += 168 + 88 + 96;
            sty += 120 - 24 - 12;
            this.addText(new Startext(c + "我攀上云端",stx,sty + 12));
            this.addText(new Startext(c + "人群为我欢呼",stx,sty + 24));
            this.addText(new Startext(c + "为那蔚蓝的梦",stx,sty + 36));
            this.addText(new Startext(c + "裂开道道缝隙",stx,sty + 48));
         }
         c = DEFAULTC;
         stx = X[8] * 16 * 24 + 0;
         sty = Y[8] * 16 * 24 + 0;
         if(Boolean(Uni.MYSTARS[8]))
         {
            c = SOLVEDC;
            this.addText(new Startext(c + "默默地",stx,sty + 12));
            this.addText(new Startext(c + "憎恶着它",stx,sty + 24));
         }
         this.addText(new Startext(c + "绝望的我",stx,sty - 24));
         this.addText(new Startext(c + "对它视而不见——",stx,sty - 12));
         c = DEFAULTC;
         stx = X[9] * 16 * 24 - 72;
         sty = Y[9] * 16 * 24 + 192 - 36;
         if(Boolean(Uni.MYSTARS[9]))
         {
            c = SOLVEDC;
         }
         this.addText(new Startext(c + "天空",stx,sty - 48));
         this.addText(new Startext(c + "今日入我梦中",stx + 8,sty - 36));
         this.addText(new Startext(c + "那些云，",stx + 16,sty - 24));
         this.addText(new Startext(c + "令我屏住了呼吸",stx + 24,sty - 12));
         if(Boolean(Uni.MYSTARS[9]))
         {
            stx += 32 + 8;
            this.addText(new Startext(c + "我执迷不悟，",stx,sty + 12));
            this.addText(new Startext(c + "永远也看不见：",stx + 8,sty + 24));
            this.addText(new Startext(c + "我那蓝眼睛的天空，",stx + 16,sty + 36));
            this.addText(new Startext(c + "它也梦见了我",stx + 24 + 8,sty + 48 + 12));
         }
         c = SOLVEDC;
         stx = X[10] * 16 * 24 - 24;
         sty = Y[10] * 16 * 24 - 24;
         if(Uni.HOMECOMPLETE)
         {
            this.addText(new Startext(c + "忘",stx,sty));
            this.addText(new Startext(c + "记",stx,sty + 12));
            this.addText(new Startext(c + "真",stx + 192,sty));
            this.addText(new Startext(c + "相",stx + 192,sty + 12));
            this.addText(new Startext(c + "泯",stx + 192,sty + 192));
            this.addText(new Startext(c + "灭",stx + 192,sty + 204));
            this.addText(new Startext(c + "人们常说，无知即是福。但凡",stx + 48,sty + 24));
            this.addText(new Startext(c + "你不知道的事，就都伤害不了",stx + 48,sty + 36));
            this.addText(new Startext(c + "你。眼不见则心不烦，看不见便",stx + 24,sty + 48));
            this.addText(new Startext(c + "不惦记。太过聪明反而是一种愚",stx + 24,sty + 60));
            this.addText(new Startext(c + "行。知识带来清醒，清醒便是苦",stx + 24,sty + 72));
            this.addText(new Startext(c + "难。有时不如睁一只眼，闭一只",stx + 24,sty + 84));
            this.addText(new Startext(c + "眼。装疯卖傻才是最划算的选择。",stx + 24,sty + 96));
            this.addText(new Startext(c + "你不知道的事情，永远伤害不了",stx + 24,sty + 108));
            this.addText(new Startext(c + "你。那些善意的小小谎言，又有什",stx + 24,sty + 120));
            this.addText(new Startext(c + "么关系？无知即是福气，知道得越",stx + 24,sty + 132));
            this.addText(new Startext(c + "少越安宁。你不知道的事，便伤不",stx + 24,sty + 144));
            this.addText(new Startext(c + "到你分毫。请记住，无知即是福。",stx + 24,sty + 156));
            this.addText(new Startext(c + "所以啊，装傻才是最划算的。",stx + 48,sty + 168));
            this.addText(new Startext(c + "无知即是福，无知即是安宁。",stx + 48,sty + 180));
         }
         c = DEFAULTC;
         this.addText(new Startext(c + "谎",stx,sty + 192));
         this.addText(new Startext(c + "言",stx,sty + 204));
         this.addText(new Startext(c + "你不知道的事，便伤不",stx + 84,sty + 144));
         this.addText(new Startext(c + "请记住，无知即是福。",stx + 84,sty + 156));
         this.addText(new Startext(c + "所以啊，装傻才是最划算的。",stx + 48,sty + 168));
         this.addText(new Startext(c + "无知即是福，无知即是安宁。",stx + 48,sty + 180));
         var ns:int = 0;
         for(var i:int = 0; i < 10; i++)
         {
            if(Boolean(Uni.MYSTARS[i]))
            {
               ns++;
            }
         }
         if(ns == 10)
         {
            c = SOLVEDC;
            this.addText(new Startext(c + "它将毁灭你。",stx + 78,sty - 36));
         }
         this.addText(new Startext(c + ((Boolean(Uni.MYSTARS[9]) ? "快" : "　") + (Boolean(Uni.MYSTARS[7]) ? "些" : "　") + (Boolean(Uni.MYSTARS[2]) ? "远离" : "　　") + (Boolean(Uni.MYSTARS[4]) ? "这" : "　") + (Boolean(Uni.MYSTARS[8]) ? "地方，" : "　　")),stx + 66,sty - 36 - 12 * 2));
         this.addText(new Startext(c + ((Boolean(Uni.MYSTARS[5]) ? "我们" : "　　") + (Boolean(Uni.MYSTARS[6]) ? "早已" : "　　") + (Boolean(Uni.MYSTARS[3]) ? "遗忘" : "　　") + (Boolean(Uni.MYSTARS[0]) ? "的" : "　") + (Boolean(Uni.MYSTARS[1]) ? "真相" : "　　") + (ns == 10 ? "：" : "")),stx + 54,sty - 36 - 12 * 1));
      }
      
      private function draw_island(x:int, y:int, isl_id:int) : void
      {
         var portalxy:Point = null;
         var portal:XML = null;
         var portalblock:Block = null;
         var solid:XML = null;
         var i:int = 0;
         var j:int = 0;
         var bx:int = 0;
         var by:int = 0;
         var ghostportal:BlockPortal = null;
         var source:Class = ISLANDS[isl_id];
         var file:ByteArray = new source();
         var level:XML = XML(file.readUTFBytes(file.length));
         if(Boolean(level.objects[0]))
         {
            for each(portal in level.objects[0].portal)
            {
               portalxy = new Point(x * 16 - 8 + portal.@x / 16,y * 16 - 8 + portal.@y / 16);
               this.portalxys[isl_id + 1] = portalxy;
               if(isl_id + 1 == Limbo.portalnumber)
               {
                  this.px = portalxy.x;
                  this.py = portalxy.y - 1;
                  BBoss.del(this.px,this.py);
               }
               if(!(isl_id >= 9 && !Uni.HOMECOMPLETE))
               {
                  portalblock = BBoss.find(portalxy.x,portalxy.y);
                  if(Boolean(portalblock))
                  {
                     portalblock.invinc = false;
                     portalblock = BBoss.replace(BlockPortal,portalxy.x,portalxy.y,0,null,[isl_id + 1],false);
                     (portalblock as BlockPortal).lit = Uni.MYSTARS[isl_id + 1];
                  }
                  else
                  {
                     portalblock = BBoss.add(BlockPortal,portalxy.x,portalxy.y,0,null,[isl_id + 1]);
                     (portalblock as BlockPortal).lit = Uni.MYSTARS[isl_id + 1];
                  }
               }
            }
         }
         if(Boolean(level.solid[0]))
         {
            for each(solid in level.solid[0].rect)
            {
               for(i = 0; i < solid.@w / 16; i++)
               {
                  for(j = 0; j < solid.@h / 16; j++)
                  {
                     bx = x * 16 - 8 + i + solid.@x / 16;
                     by = y * 16 - 8 + j + solid.@y / 16;
                     if(BBoss.find(bx,by) is BlockPortal)
                     {
                        if(!(isl_id < 9 || Uni.HOMECOMPLETE))
                        {
                           ghostportal = BBoss.find(bx,by) as BlockPortal;
                           if(Boolean(ghostportal))
                           {
                              ghostportal.invinc = false;
                              ghostportal.erase();
                              trace("The ghostportal is erased.");
                           }
                           BBoss.replace(BlockRock,bx,by,2,null,[-1]);
                        }
                     }
                     else
                     {
                        BBoss.replace(BlockRock,bx,by,2,null,[-1]);
                     }
                  }
               }
            }
         }
         switch(isl_id)
         {
            case 0:
         }
      }
      
      private function draw_poes(island:int, rank:int, tx:int, ty1:int, ty2:int) : void
      {
         switch(island)
         {
            case 1:
               if(rank > 1)
               {
                  if(rank != 2)
                  {
                     if(rank != 3)
                     {
                        if(rank != 4)
                        {
                           if(rank == 5)
                           {
                           }
                        }
                     }
                  }
               }
               break;
            case 2:
               if(rank <= 1)
               {
                  this.draw_centeredtext("失控的藤蔓，",tx,ty1);
                  this.draw_centeredtext("终成吞没一切的荒芜。",tx,ty2);
               }
               else if(rank == 2)
               {
                  this.draw_centeredtext("",tx,ty1);
                  this.draw_centeredtext("",tx,ty2);
               }
               else if(rank == 3)
               {
                  this.draw_centeredtext("",tx,ty1);
                  this.draw_centeredtext("",tx,ty2);
               }
               else
               {
                  this.draw_centeredtext("",tx,ty1);
                  this.draw_centeredtext("",tx,ty2);
               }
         }
      }
      
      private function draw_centeredtext(t:String, x:int, y:int, needstar:int = -1, neednostar:int = -1) : void
      {
         if(needstar >= 0 && !Uni.MYSTARS[needstar])
         {
            return;
         }
         if(neednostar >= 0 && Boolean(Uni.MYSTARS[needstar]))
         {
            return;
         }
         var st:Startext = new Startext(t,x,y);
         st.x -= int(Startext.widthOfString(t) / 2);
         add(st);
      }
      
      override public function update() : void
      {
         var gotoportal:int = 0;
         if(BBoss.isHome && !Uni.HOMEENDING)
         {
            gotoportal = -1;
            if(false && Input.check(Key.CONTROL))
            {
               if(Input.pressed(Key.DIGIT_1))
               {
                  gotoportal = 9;
               }
               if(Input.pressed(Key.DIGIT_3))
               {
                  gotoportal = 7;
               }
               if(Input.pressed(Key.DIGIT_2))
               {
                  gotoportal = 2;
               }
               if(Input.pressed(Key.DIGIT_4))
               {
                  gotoportal = 4;
               }
               if(Input.pressed(Key.DIGIT_5))
               {
                  gotoportal = 8;
               }
               if(Input.pressed(Key.DIGIT_6))
               {
                  gotoportal = 5;
               }
               if(Input.pressed(Key.DIGIT_7))
               {
                  gotoportal = 6;
               }
               if(Input.pressed(Key.DIGIT_8))
               {
                  gotoportal = 3;
               }
               if(Input.pressed(Key.DIGIT_9))
               {
                  gotoportal = 1;
               }
               if(Input.pressed(Key.DIGIT_0))
               {
                  gotoportal = 0;
               }
            }
            if(gotoportal >= 0)
            {
               portalnumber = gotoportal;
               if(Boolean(this.farmer))
               {
                  this.farmer.dramadie();
               }
               this.addFarmer();
            }
         }
         if(BBoss.isHome && Farmer.seed_count + Farmer.numseeds > 0)
         {
            Uni.save("SEEDS",Farmer.seed_count + Farmer.numseeds);
         }
         else
         {
            Uni.save("SEEDS",-1);
         }
         this.update_camera();
         super.update();
         Transition.update();
      }
      
      private function update_camera() : void
      {
         if(!this.c)
         {
            this.c = new Point(FP.camera.x,FP.camera.y);
         }
         if(this.farmer.floor && this.farmer.v.y >= 0 || this.farmer.cam_force_follow)
         {
            this.target = new Point(this.farmer.x + 12 - this.center.x,this.farmer.y + 12 - this.center.y);
            if(this.instacam)
            {
               this.c.x = this.target.x;
               this.c.y = this.target.y;
               this.c.x = this.target.x;
               this.c.y = this.target.y;
               this.instacam = false;
            }
         }
         this.c.x = FP.approach(this.c.x,this.target.x,Math.max(Math.abs(this.c.x - this.target.x) * 0.05,0.5));
         if(Math.abs(this.c.x - this.target.x) < 0.5)
         {
            this.c.x = this.target.x;
         }
         this.c.y = FP.approach(this.c.y,this.target.y,Math.max(Math.abs(this.c.y - this.target.y) * 0.05,0.5));
         if(Math.abs(this.c.y - this.target.y) < 0.5)
         {
            this.c.y = this.target.y;
         }
         BBoss.setmid(this.c.x + this.center.x,this.c.y + this.center.y);
         FP.camera = new Point(int(this.c.x),int(this.c.y));
      }
      
      override public function render() : void
      {
         super.render();
         Transition.render();
      }
   }
}
