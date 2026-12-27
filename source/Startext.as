package
{
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import net.flashpunk.Entity;
   import net.flashpunk.FP;
   import net.flashpunk.graphics.Image;
   import net.flashpunk.graphics.Spritemap;
   
   public class Startext extends Entity
   {
      
      private static const FONT:Class = Startext_FONT;
      
      private static const alphabet:String = "0123456789abcdefghijklmnopqrstuvwxyz!,.?" + "RULD\':;-";
      
      private static const CJK_GLYPHS:String = "—　。一上下不与世个中为么之也了事于云些人什今仍令以们任众会伤估伸但位住何作你使便倍借傻入全关其再写凡出分切划则到制前动化卖危即却去又双反口只可向吞否启吸告味呼命哭唯啊善回圣在地坠埃境声复够大天太夫失头如始子宁它安定宝害家容宿寂对寻将小少尘尝就尽局屏属崩己已带常干平年延开弃式张弯归当彼往得心必忆忘快思恢息恶悟情惦想意愚愿憎懦戏成我战所手才打执择按挖掘接控摘擦攀放效救敢散斗新方无日早时明易昔星是晓暗暮更曾最月有望朝未术来析梦模欢正此死毁毫气永沉没沦沼泣泥注泪泯流消清游滋演灭烦爱片物牵玩生画界疑疯痕的盲相看真眼着睁睛知破碎福离种移究穹空窗竟章端算系终结给绝缝美群翔考者而聪肯能臂自致色芜苦英荒蓝蔓蔚藏藤行被裂装要见视触言警计认让记设识试说请谎走起越跃跳身轻辨辰过迎返还这进远迷追选逐途逝道遗那都醒里重量长闭间际陷隐隙难雄静音飞首鸟黑默（），：；？";
      
      public static const DEFAULTC:uint = 7176592;
      
      public static const DEFAULTS:String = "6d8190";
      
      private var glyph:Spritemap = new Spritemap(FONT,12,12);
      
      private var cacheDict:Dictionary = null;
      
      private var yet_unrendered:String = null;
      
      private var _text:String;
      
      public var angle:Number = 0;
      
      public var alpha:Number = 1;
      
      public var wait:int = 1;
      
      public function Startext(t:String, x:int, y:int)
      {
         super(x,y);
         layer = 99;
         this.text = t;
      }
      
      private static function latinIndex(c:String) : int
      {
         var idx:int = alphabet.indexOf(c);
         if(idx >= 0)
         {
            return idx;
         }
         if(c.length == 1 && c >= "A" && c <= "Z")
         {
            return alphabet.indexOf(c.toLowerCase());
         }
         return -1;
      }
      
      private static function glyphWidth(c:String) : int
      {
         if(c == " ")
         {
            return 8;
         }
         return c.charCodeAt(0) < 128 ? 8 : 12;
      }
      
      public static function widthOfString(t:String) : Number
      {
         var i:int = 0;
         var c:String = null;
         var w:int = 1;
         for(i = 0; i < t.length; i++)
         {
            c = t.charAt(i);
            if(c == "*")
            {
               i += 6;
            }
            else
            {
               w += glyphWidth(c);
            }
         }
         return w;
      }
      
      internal function generateBitmap(t:String) : BitmapData
      {
         var i:int = 0;
         var r:int = 0;
         var c:String = null;
         if(t.length == 0)
         {
            return null;
         }
         var w:int = 0;
         var h:int = 12;
         var x:int = 0;
         w = widthOfString(t);
         var bitdat:BitmapData = new BitmapData(w,h,true,0);
         var colour:uint = uint(Startext.DEFAULTC);
         for(i = 0; i < t.length; i++)
         {
            c = t.charAt(i);
            if(c == "*")
            {
               colour = uint("0x" + t.substr(i + 1,6));
               i += 6;
            }
            else
            {
               var fi:int = latinIndex(c);
               if(fi < 0 && c != " ")
               {
                  var ci:int = CJK_GLYPHS.indexOf(c);
                  if(ci >= 0)
                  {
                     fi = 50 + ci;
                  }
               }
               if(fi >= 0)
               {
                  this.glyph.frame = fi;
                  this.glyph.color = colour;
                  this.glyph.render(bitdat,new Point(x,0),new Point());
               }
               x += glyphWidth(c);
            }
         }
         return bitdat;
      }
      
      public function set text(t:String) : void
      {
         if(this._text == t)
         {
            return;
         }
         if(t == "")
         {
            this._text = t;
            graphic = null;
            width = 0;
            height = 0;
            return;
         }
         if(Boolean(this.cacheDict))
         {
            if(this.cacheDict[t] == undefined)
            {
               this.cacheDict[t] = this.generateBitmap(t);
            }
            graphic = new Image(this.cacheDict[t]);
         }
         else
         {
            graphic = new Image(this.generateBitmap(t));
         }
         width = (graphic as Image).width;
         height = (graphic as Image).height;
         this._text = t;
      }
      
      public function get text() : String
      {
         return this._text;
      }
      
      override public function render() : void
      {
         var image:Image = null;
         if(!onCamera)
         {
            return;
         }
         if(this.wait > 0)
         {
            --this.wait;
         }
         else
         {
            image = graphic as Image;
            if(Boolean(image))
            {
               image.angle = this.angle;
               image.alpha = this.alpha;
               image.render(FP.buffer,new Point(x,y),FP.camera);
            }
         }
      }
   }
}
