package
{
   import flash.desktop.NativeApplication;
   import flash.display.StageDisplayState;
   import flash.events.ContextMenuEvent;
   import flash.events.Event;
   import flash.net.SharedObject;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import flash.ui.ContextMenu;
   import flash.ui.ContextMenuItem;
   import net.flashpunk.Engine;
   import net.flashpunk.FP;
   import net.flashpunk.Screen;
   import net.flashpunk.utils.Draw;
   import net.flashpunk.utils.Input;
   import net.flashpunk.utils.Key;
   
   [SWF(width="600",height="600",backgroundColor="#ffffff",frameRate="50")]
   public class Main extends Engine
   {
      
      private static var menuitem_cb:ContextMenuItem;
      
      private static var menuitem_fullscreen:ContextMenuItem;
      
      private static var menuitem_scaleplus:ContextMenuItem;
      
      private static var menuitem_scalereset:ContextMenuItem;
      
      private static var menuitem_help:ContextMenuItem;
      
      private static var _cb:Boolean = false;
      
      private static var _scale:int = 1;
      
      private static var lastStageWidth:int = 600;
      
      private static var lastStageHeight:int = 600;
      
      private const allow_us_all:Array = ["dropbox.com"];
      
      private const pass_tokens:Array = ["4452540"];
      
      private var idleOut:int = 0;
      
      private var versiontext:Startext = new Startext("更新：2013年4月8日",0,0);
      
      public function Main()
      {
         Screen.STARTINGCOLOR = 16777215;
         Uni.initialize();
         NativeApplication.nativeApplication.addEventListener(Event.EXITING,this.applicationExitHandler);
         super(600,600,50,true);
         if(this.stage && this.stage.nativeWindow)
         {
            this.stage.nativeWindow.title = "星种朝圣者";
         }
         var c_menu:ContextMenu = new ContextMenu();
         c_menu.hideBuiltInItems();
         menuitem_cb = new ContextMenuItem("开启色盲模式（让种子更容易分辨）");
         menuitem_cb.addEventListener(ContextMenuEvent.MENU_ITEM_SELECT,CBTOGGLE);
         c_menu.customItems.push(menuitem_cb);
         menuitem_scaleplus = new ContextMenuItem("放大到 2 倍");
         menuitem_scaleplus.addEventListener(ContextMenuEvent.MENU_ITEM_SELECT,SCALEPLUS);
         c_menu.customItems.push(menuitem_scaleplus);
         menuitem_scalereset = new ContextMenuItem("当前已为 1 倍");
         menuitem_scalereset.addEventListener(ContextMenuEvent.MENU_ITEM_SELECT,SCALERESET);
         menuitem_scalereset.enabled = false;
         c_menu.customItems.push(menuitem_scalereset);
         stage.addEventListener(Event.FULLSCREEN,this.onFullscreenChange);
         menuitem_fullscreen = new ContextMenuItem("进入全屏");
         menuitem_fullscreen.addEventListener(ContextMenuEvent.MENU_ITEM_SELECT,FULLSCREEN);
         c_menu.customItems.push(menuitem_fullscreen);
         contextMenu = c_menu;
         this.gogogo();
      }
      
      public static function set COLOURBLIND(b:Boolean) : void
      {
         if(b == _cb)
         {
            return;
         }
         Uni.save("CBLIND",_cb = b);
         if(!b)
         {
            menuitem_cb.caption = "开启色盲模式（让种子更容易分辨）";
         }
         else
         {
            menuitem_cb.caption = "关闭色盲模式";
         }
      }
      
      public static function get COLOURBLIND() : Boolean
      {
         return _cb;
      }
      
      private static function CBTOGGLE(e:ContextMenuEvent) : void
      {
         COLOURBLIND = !COLOURBLIND;
      }
      
      public static function FULLSCREEN(e:ContextMenuEvent) : void
      {
         if(!FP.stage)
         {
            return;
         }
         if(FP.stage.displayState == StageDisplayState.NORMAL)
         {
            FP.stage.displayState = StageDisplayState.FULL_SCREEN_INTERACTIVE;
         }
         else
         {
            FP.stage.displayState = StageDisplayState.NORMAL;
         }
      }
      
      public static function set SCREENSCALE(i:int) : void
      {
         if(i < 1)
         {
            i = 1;
         }
         if(i == _scale)
         {
            return;
         }
         var so:SharedObject = SharedObject.getLocal(Uni.SAVEFILENAME);
         Uni.save("SSCALE",FP.screen.scale = _scale = i);
         lastStageWidth = lastStageHeight = -1;
         Uni.flush();
         if(i == 1)
         {
            menuitem_scalereset.caption = "当前已为 1 倍";
            menuitem_scalereset.enabled = false;
         }
         else
         {
            menuitem_scalereset.caption = "恢复到 1 倍";
            menuitem_scalereset.enabled = true;
         }
         menuitem_scaleplus.caption = "放大到 " + (i + 1) + " 倍";
      }
      
      public static function get SCREENSCALE() : int
      {
         return _scale;
      }
      
      private static function SCALEPLUS(e:ContextMenuEvent) : void
      {
         var _loc3_:int = int(SCREENSCALE + 1);
         SCREENSCALE = _loc3_;
      }
      
      private static function SCALERESET(e:ContextMenuEvent) : void
      {
         SCREENSCALE = 1;
      }
      
      private static function GETHELP(e:ContextMenuEvent) : void
      {
         var targetURL:URLRequest = new URLRequest("http://www.starseedpilgrim.com/help.html");
         navigateToURL(targetURL);
      }
      
      private function applicationExitHandler(e:Event) : void
      {
         Uni.flush();
      }
      
      private function onFullscreenChange(e:Event) : void
      {
         if(!FP.stage)
         {
            return;
         }
         if(FP.stage.displayState == StageDisplayState.NORMAL)
         {
            menuitem_fullscreen.caption = "进入全屏";
         }
         else
         {
            menuitem_fullscreen.caption = "返回窗口模式";
         }
      }
      
      public function gogogo() : void
      {
         if(Boolean(Uni.load("CBLIND")))
         {
            Main.COLOURBLIND = Uni.load("CBLIND") as Boolean;
         }
         if(Boolean(Uni.load("SSCALE")))
         {
            Main.SCREENSCALE = Uni.load("SSCALE") as int;
         }
         FP.screen.color = 16777215;
         Input.define("L",Key.LEFT);
         Input.define("R",Key.RIGHT);
         Input.define("JUMP",Key.UP);
         Input.define("SEED",Key.SPACE,Key.Z,Key.X);
         Input.define("DIG",Key.DOWN);
         Input.define("CHEAT1",Key.Q);
         Input.define("CHEAT2",Key.P);
         Input.define("HOME",Key.H);
         Input.define("IDLE",Key.I);
         if(Boolean(Uni.load("SEEDS")))
         {
            FP.world = new Limbo(true);
            Farmer.seed_count = Uni.load("SEEDS") as int;
            if(Farmer.seed_count < 0)
            {
               Farmer.seed_count = 0;
            }
            trace(Farmer.seed_count);
         }
         else
         {
            FP.world = new Limbo_Menu_First();
            Farmer.seed_count = 10;
            Uni.clear();
         }
         Uni.flush();
      }
      
      override public function update() : void
      {
         if(Uni.IGF_PAVILION_DEMO)
         {
            if(Input.check(Key.CONTROL))
            {
               if(Input.pressed(Key.DIGIT_0))
               {
                  Uni.CONTROLLERMODE = 0;
                  Limbo.changeController(0);
               }
               if(Input.pressed(Key.DIGIT_1))
               {
                  Uni.CONTROLLERMODE = 1;
                  Limbo.changeController(1);
               }
               if(Input.pressed(Key.DIGIT_2))
               {
                  Uni.CONTROLLERMODE = 2;
                  Limbo.changeController(2);
               }
            }
            if(Input.check("HOME") || !Farmer.farmer || Farmer.farmer.v.x != 0 || Farmer.farmer.v.y != 0 || FP.world is Limbo_Idle)
            {
               this.idleOut = 0;
            }
            else if(this.idleOut > 50 * 30)
            {
               Transition.white = 1;
               Transition.whiteaccel = -0.04;
               FP.world = new Limbo_Idle();
            }
            else
            {
               if(Input.check("IDLE"))
               {
                  this.idleOut += 10;
               }
               ++this.idleOut;
            }
         }
         if(stage.stageHeight != lastStageHeight)
         {
            lastStageHeight = stage.stageHeight;
            FP.screen.y = (stage.stageHeight - FP.screen.height * FP.screen.scale) / 2;
         }
         if(stage.stageWidth != lastStageWidth)
         {
            lastStageWidth = stage.stageWidth;
            FP.screen.x = (stage.stageWidth - FP.screen.width * FP.screen.scale) / 2;
         }
         super.update();
         Noise.update();
      }
      
      override public function render() : void
      {
         super.render();
         if(Input.check(Key.F1))
         {
            this.versiontext.x = FP.camera.x;
            this.versiontext.y = FP.camera.y;
            this.versiontext.render();
         }
         if(this.idleOut > 15 * 50)
         {
            Draw.rect(FP.camera.x,FP.camera.y,600,600,16777215,Math.pow((this.idleOut - 15 * 50) * 1.1 / (15 * 50),2));
         }
      }
   }
}
