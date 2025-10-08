package script.prefabScript
{
	import laya.components.Script;
	import laya.events.Event;
	import laya.ui.Box;
	import laya.ui.Button;
	import laya.ui.Label;
	import laya.utils.Browser;
	
	public class CopyLableController extends Script
	{
		private var uiSkin:Box;

		private var copyBtn:Button;
		public function CopyLableController()
		{
			super();
		}
		
		override public function onEnable():void {
			
			uiSkin = this.owner as Box;
			
			 copyBtn = uiSkin.getChildByName("copyBtn") as Button;
			copyBtn.visible = false;
			var lbl:Label = uiSkin.getChildByName("lbl") as Label;

			uiSkin.on(Event.MOUSE_OVER,this,function(){
				
				uiSkin.width = lbl.textField.textWidth + 50;
				Laya.timer.frameOnce(2,this,function(){
					
					copyBtn.x = lbl.textField.textWidth+1;
					copyBtn.visible= true;

				});
			});
			
			uiSkin.on(Event.MOUSE_OUT,this,function(){
				
				copyBtn.visible= false;
			});
			
			copyBtn.on(Event.CLICK,this,function(){
				
				
				var dateInput = Browser.document.createElement("input");				
				
				dateInput.type ="text";
				dateInput.value = lbl.text;
				Browser.document.body.appendChild(dateInput);//添加到舞台
				dateInput.select();
				
				window.document.execCommand('copy');
				Browser.document.body.removeChild(dateInput);//添加到舞台				
				
			});
			
		}
	}
}