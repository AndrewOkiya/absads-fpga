
module part2(iResetn,inext,ivoice,idriving,iwithdraw,idoor,iClock,oX,oY,oColour,oPlot,H1);
   parameter X_SCREEN_PIXELS = 8'd160;
   parameter Y_SCREEN_PIXELS = 7'd120;
   parameter Aaddress=5;
   input wire iResetn,inext,ivoice,idriving,iwithdraw,idoor;
   input wire iClock;
   output wire [7:0] oX;         // VGA pixel coordinates
   output wire [6:0] oY;
   output wire [2:0] oColour;     // VGA pixel colour (0-7)
   output wire 	     oPlot;       // Pixel draw enable
   output wire [3:0] H1;
   //
   // Your code goes here
   wire soundmode,voi,doorsigcontrol,videoclock;
   wire [5:0] vn1;
   wire [5:0] vn2;
   wire [2:0] videoset;
   wire [Aaddress:0] outaudio;
   wire [Aaddress:0] doorsig;
   //wire [3:0]oo;
   Audiodoortip door(iClock,!idoor,idriving,doorsig,doorsigcontrol);
   Audioout audioout(iClock,ivoice,outaudio,soundmode,doorsig,doorsigcontrol);
   driving_control control(iClock,!inext,idriving,!iResetn,!iwithdraw,soundmode,voi,outaudio,videoset,vn1,vn2,H1);
   VGAoutput vga(iClock,videoclock,videoset,vn1,vn2,oX,oY,oColour,oPlot);
   RateDivider divider(iClock,videoclock);
   //Hex_decoder hex1(oo,H1);
   //

endmodule // part2

module RateDivider
#(parameter CLOCK_FREQUENCY = 50000000) (
input wire ClockIn,
output wire Enable
);
reg [30:0]Counter;
initial Counter = CLOCK_FREQUENCY/12-1;
assign Enable=(!Counter);
always @(posedge ClockIn) begin
   if((!Counter))
        Counter <= CLOCK_FREQUENCY/12-1;
   else
    Counter<=Counter-1;
end
endmodule

module VGAoutput(
    input wire clk,
	input wire videoclock,
    input wire [2:0] videoset,
    input wire [5:0] d1,
    input wire [5:0] d2,
    output wire [7:0]oX,
    output wire [6:0]oY,
    output reg [2:0]oColour,
	output reg oPlot
);
reg [45:0] initialscr[6:0];
initial begin
	initialscr[0]=45'h711C7D1704;
	initialscr[1]=45'h89A2051204;
	initialscr[2]=45'h8120051204;
	initialscr[3]=45'h41103D3204;
	initialscr[4]=45'h2108055204;
	initialscr[5]=45'h1104059204;
	initialscr[6]=45'hFBBE7D177C;
end
reg [55:0] nextstop[6:0];
initial begin
	nextstop[0]=55'h00F39F38FA2FA2;
	nextstop[1]=55'h0D1444442220A2;
	nextstop[2]=55'h0D1444042140A2;
	nextstop[3]=55'h00F444382087A6;
	nextstop[4]=55'h0C1444402140AA;
	nextstop[5]=55'h0C1444442220B2;
	nextstop[6]=55'h00138438222FA2;
end
reg [60:0] finalstop[6:0];
initial begin
	finalstop[0]=60'h00F39F3809C8BBE;
	finalstop[1]=60'h0D1444440A28902;
	finalstop[2]=60'h0D1444040A28902;
	finalstop[3]=60'h00F444380A2991E;
	finalstop[4]=60'h0C1444400BEA902;
	finalstop[5]=60'h0C1444440A2C902;
	finalstop[6]=60'h00138438FA28B82;
end
reg [159:0] stopname [0:4][0:6];
initial begin
	stopname[0][0]=159'h00F7DF45F3889C8BE;
	stopname[0][1]=159'h01104444144DA2882;
	stopname[0][2]=159'h01104444104AA2502z;
	stopname[0][3]=159'h00F3C44CF04AA221E;
	stopname[0][4]=159'h011044541048BE502;
	stopname[0][5]=159'h011044641448A2882;
	stopname[0][6]=159'h0117C445F388A28BE;
	stopname[1][0]=159'h01C8B8E0BA278722E8BE0BE0E79CF8E89CF9C;
	stopname[1][1]=159'h02289120922888A24D82082128A20928A2222;
	stopname[1][2]=159'h00289220922880A24A82082228A20A28A2202;
	stopname[1][3]=159'h00299220922780A64A9E09E227A27A29A221C;
	stopname[1][4]=159'h032A922092288CAA4882082228A20A2ABE220;
	stopname[1][5]=159'h022C9120922888B24882082128A2092CA2222;
	stopname[1][6]=159'h01C8B8EFB9C78722E8BEF820E89C08E8A221C;
	stopname[2][0]=159'h00E45C705D13C8BEE71E78271C;
	stopname[2][1]=159'h011448904914488848A28828A2;
	stopname[2][2]=159'h001449104914488848A2882882;
	stopname[2][3]=159'h0014C9104913C888489E782882;
	stopname[2][4]=159'h0195491049144F884FA2882FB2;
	stopname[2][5]=159'h011648904914488848A28828A2;
	stopname[2][6]=159'h00E45C77DCE3C888E8A27BE89C;
	stopname[3][0]=159'h03DF7D17CE22FA271E;
	stopname[3][1]=159'h0441111051220A28A2;
	stopname[3][2]=159'h0441111041220A28A2;
	stopname[3][3]=159'h03CF1133C1267A289E;
	stopname[3][4]=159'h04411150412A0BEFA2;
	stopname[3][5]=159'h0441119051320A28A2;
	stopname[3][6]=159'h045F1117CE22FA289E;
	stopname[4][0]=159'h0027228A2;
	stopname[4][1]=159'h0028A28B6;
	stopname[4][2]=159'h0028A252A;
	stopname[4][3]=159'h0028A222A;
	stopname[4][4]=159'h002FBE222;
	stopname[4][5]=159'h0028A2222;
	stopname[4][6]=159'h03E8A2222;
end
reg [50:0] depature[6:0];
initial begin
	depature[0]=50'h0F9E8BE71EF8E;
	depature[1]=50'h00A28888A2092;
	depature[2]=50'h00A28888A20A2;
	depature[3]=50'h079E88889E7A2;
	depature[4]=50'h00A2888F820A2;
	depature[5]=50'h00A2888882092;
	depature[6]=50'h0FA2708882F8E;
end
reg [65:0] arriving[6:0];
initial begin
	arriving[0]=65'h01F38722E8B9E79C;
	arriving[1]=65'h184448A2489228A2;
	arriving[2]=65'h184440A2489228A2;
	arriving[3]=65'h004440A64891E7A2;
	arriving[4]=65'h1847CCAA451228BE;
	arriving[5]=65'h184448B2451228A2;
	arriving[6]=65'h00444722E23A28A2;
end
reg [300:0] sroscr [6:0];
reg [5:0] current_state, next_state;
reg done;
reg [2:0] waitinglist;
integer xdot,ydot,sd1,sd2,nowat,length,i,xparse;
assign oX=xdot;
assign oY=ydot;
localparam 	white=3'b111,
			black=3'b0,
			red=3'b100;
localparam  inilength=42,
			nextlength=53,
			finallength=57,
			depaturelength=49,
			arrivinglength=63;
localparam	[8:0] stoplength[4:0]='{35,72,102,147,66};
localparam  S_LOAD_sleep    = 5'd0,
            S_LOAD_blacking   = 5'd1,
			S_LOAD_initializing   = 5'd2,
			S_LOAD_scrolling   = 5'd3,
			S_LOAD_waiting   = 5'd4,
			S_LOAD_blackingpre   = 5'd5,
			S_LOAD_initializingpre   = 5'd6,
			S_LOAD_movingpre   = 5'd7,
			S_LOAD_moving   = 5'd8,
			S_LOAD_depaturepre = 5'd11,
			S_LOAD_depature = 5'd12;
always@(*)
begin: state_table
case (current_state)
	S_LOAD_sleep: begin
		case(videoset)
		3'd0: next_state = S_LOAD_sleep;
		3'd1: next_state = S_LOAD_initializingpre;
		3'd2: next_state = S_LOAD_initializingpre;
		3'd3: next_state = S_LOAD_blackingpre;
		3'd4: next_state = S_LOAD_initializingpre;
		default: next_state = S_LOAD_sleep;
		endcase
	end
	S_LOAD_blackingpre : begin
		next_state =S_LOAD_blacking;
	end
	S_LOAD_blacking : begin
		if(done) next_state = S_LOAD_sleep;
		else next_state =S_LOAD_blacking;
	end
	S_LOAD_initializingpre : begin
		next_state =S_LOAD_initializing;
	end
	S_LOAD_initializing : begin
		if(videoset==3'd3) next_state = S_LOAD_blackingpre;
		else if(done) begin
			case(waitinglist)
			3'd1: next_state = S_LOAD_scrolling;
			3'd2: next_state = S_LOAD_scrolling;
			3'd3: next_state = S_LOAD_blackingpre;
			3'd4: next_state = S_LOAD_depaturepre;
			default: next_state = S_LOAD_sleep;
		endcase
		end
		else next_state =S_LOAD_initializing;
	end
	S_LOAD_scrolling : begin
		next_state =S_LOAD_movingpre;
	end
	S_LOAD_movingpre : begin
		next_state =S_LOAD_moving;
	end
	S_LOAD_moving : begin
		if(videoset!=3'd0) begin 
			case(videoset)
			3'd1: next_state = S_LOAD_scrolling;
			3'd2: next_state = S_LOAD_scrolling;
			3'd3: next_state = S_LOAD_blackingpre;
			3'd4: next_state = S_LOAD_depaturepre;
			default: next_state = S_LOAD_sleep;
			endcase
		end
		else if(done) next_state = S_LOAD_waiting;
		else next_state =S_LOAD_moving;
	end
	S_LOAD_waiting: begin
		if(videoset!=3'd0) begin 
			case(videoset)
			3'd1: next_state = S_LOAD_scrolling;
			3'd2: next_state = S_LOAD_scrolling;
			3'd3: next_state = S_LOAD_blackingpre;
			3'd4: next_state = S_LOAD_depaturepre;
			default: next_state = S_LOAD_sleep;
			endcase
		end
		else if(videoclock) next_state = S_LOAD_movingpre;
		else next_state =S_LOAD_waiting ;
	end
	S_LOAD_depaturepre:begin
		next_state =S_LOAD_depature;
	end
	S_LOAD_depature : begin
		if(videoset!=3'd0) begin 
			case(videoset)
			3'd1: next_state = S_LOAD_scrolling;
			3'd2: next_state = S_LOAD_scrolling;
			3'd3: next_state = S_LOAD_blackingpre;
			3'd4: next_state = S_LOAD_depaturepre;
			default: next_state = S_LOAD_sleep;
			endcase
		end
		else if(done) next_state = S_LOAD_sleep;
		else next_state =S_LOAD_depature;
	end
default:next_state =S_LOAD_sleep;
endcase
end

always @(*)
    begin: enable_signals
	done=1'b0;
	oPlot=1'b0;
	if(videoset) begin
		waitinglist=videoset;
		sd1=d1;
		sd2=d2;
	end
	case (current_state)
		S_LOAD_blackingpre: begin
			oColour=black;
		end
		S_LOAD_blacking: begin
			if(ydot==7&xdot==159)
				done=1'b1;
			oPlot=1'b1;
		end
		S_LOAD_initializingpre: begin
			oColour=red;
		end
		S_LOAD_initializing:  begin
			if(ydot==7&xdot==inilength-1)
				done=1'b1;
			oPlot=initialscr[ydot-1][xdot];
		end
		S_LOAD_scrolling: begin
			if(waitinglist==3'd1) begin
				length=nextlength+finallength+stoplength[sd1]+stoplength[sd2];
				for(i=0;i<7;i=i+1) begin
					case (sd1)
					1: sroscr[i]={stopname[4][i][(stoplength[4]-1):0],finalstop[i][(finallength-1):0],stopname[sd1][i][(stoplength[1]-1):0],nextstop[i][(nextlength-1):0]};
					2: sroscr[i]={stopname[4][i][(stoplength[4]-1):0],finalstop[i][(finallength-1):0],stopname[sd1][i][(stoplength[2]-1):0],nextstop[i][(nextlength-1):0]};
					3: sroscr[i]={stopname[4][i][(stoplength[4]-1):0],finalstop[i][(finallength-1):0],stopname[sd1][i][(stoplength[3]-1):0],nextstop[i][(nextlength-1):0]};
					4: sroscr[i]={stopname[4][i][(stoplength[4]-1):0],finalstop[i][(finallength-1):0],stopname[sd1][i][(stoplength[4]-1):0],nextstop[i][(nextlength-1):0]};
					endcase
				end
			end
			else begin
				length=arrivinglength+finallength+stoplength[sd1]+stoplength[4];
				for(i=0;i<7;i=i+1) begin
					case (sd1)
					1: sroscr[i]={stopname[4][i][(stoplength[4]-1):0],finalstop[i][(finallength-1):0],stopname[sd1][i][(stoplength[1]-1):0],arriving[i][(arrivinglength-1):0]};
					2: sroscr[i]={stopname[4][i][(stoplength[4]-1):0],finalstop[i][(finallength-1):0],stopname[sd1][i][(stoplength[2]-1):0],arriving[i][(arrivinglength-1):0]};
					3: sroscr[i]={stopname[4][i][(stoplength[4]-1):0],finalstop[i][(finallength-1):0],stopname[sd1][i][(stoplength[3]-1):0],arriving[i][(arrivinglength-1):0]};
					4: sroscr[i]={stopname[4][i][(stoplength[4]-1):0],finalstop[i][(finallength-1):0],stopname[sd1][i][(stoplength[4]-1):0],arriving[i][(arrivinglength-1):0]};
					endcase
				end
			end
		end
		S_LOAD_moving : begin
			if(ydot==7&xdot==158)
				done=1'b1;
			if(sroscr[ydot-1][xparse]) begin
				//if(xparse<nextlength)
				//oColour=red;
				//else
				oColour=white;
			end
			else
				oColour=black;
			oPlot=1'b1;
		end
		S_LOAD_depaturepre: begin
			oColour=white;
		end
		S_LOAD_depature:begin
			if(ydot==7&xdot==44+depaturelength-1)
				done=1'b1;
			oPlot=depature[ydot-1][xdot-44];
		end
	endcase
    end

always@(posedge clk)
    begin: state_FFs
        current_state <= next_state;
		case (next_state)
		S_LOAD_blackingpre: begin
			xdot<=0;
			ydot<=1;
		end
		S_LOAD_initializingpre: begin
			xdot<=0;
			ydot<=1;
		end
		S_LOAD_scrolling: begin
			nowat<=0;
		end
		S_LOAD_movingpre :begin
			xparse<=nowat;
			xdot<=44;
			ydot<=1;
		end
		S_LOAD_depaturepre :begin
			xdot<=44;
			ydot<=1;
		end
		S_LOAD_waiting:begin
			if(current_state==S_LOAD_moving) begin
				if(nowat==length-1)
					nowat<=0;
				else
					nowat<=nowat+1;
			end
		end
		endcase
		case (current_state)
		S_LOAD_blacking: begin
		if(next_state==S_LOAD_blacking) begin
			if(xdot<159)
				xdot<=xdot+1;
			else begin
				xdot<=0;
				ydot<=ydot+1;
			end
		end
		end
		S_LOAD_depature:begin
		if(next_state==S_LOAD_depature) begin
			if(xdot<44+depaturelength-1)
				xdot<=xdot+1;
			else begin
				xdot<=44;
				ydot<=ydot+1;
			end
		end
		end
		S_LOAD_initializing:begin
		if(next_state==S_LOAD_initializing) begin
			if(xdot<inilength-1)
				xdot<=xdot+1;
			else begin
				xdot<=0;
				ydot<=ydot+1;
			end
		end
		end
		S_LOAD_moving: begin
		if(next_state==S_LOAD_moving) begin
			if(xdot<158) begin
				xdot<=xdot+1;
				if(xparse==length-1)
					xparse<=0;
				else
					xparse<=xparse+1;
			end
			else begin
				xdot<=44;
				ydot<=ydot+1;
				xparse<=nowat;
			end
		end
		end
		endcase
    end // state_FFS
endmodule

module Audioout(
    input wire clk,
    input wire audioon,
    input wire [5:0]tipsig,
    input wire soundmode,
    input wire [5:0]doorsig,
    input wire doorsigcontrol,
    output reg [5:0]outputnumber,
    output reg outpulse,
    output reg audioonout
);
reg [5:0] current_state, next_state;
reg cast;
localparam  S_LOAD_sleep    = 5'd0,
            S_LOAD_stop   = 5'd1,
	    S_LOAD_casting   = 5'd2;
always@(*)
begin: state_table
case (current_state)
S_LOAD_sleep:begin
	if(cast)
	    next_state = S_LOAD_stop;
 	else
	    next_state = S_LOAD_sleep;
end
S_LOAD_stop :begin
	next_state =S_LOAD_casting;
end
S_LOAD_casting:begin
	next_state =S_LOAD_sleep;
end
default:next_state =S_LOAD_sleep;
endcase
end
always @(*)
    begin: enable_signals
	audioonout=audioon;
	outpulse=1'b0;
	cast=1'b0;
	case (current_state)
	S_LOAD_casting: begin
		outpulse=1'b1;
	end
	S_LOAD_stop :begin
		audioonout=1'b0;
	end
	S_LOAD_sleep :begin
		if(soundmode) begin
		    cast=1'b1;
		    outputnumber=tipsig+1;
		end
		else if(doorsigcontrol) begin
		    cast=1'b1;
		    outputnumber=doorsig;
		end
	end
	endcase
    end

always@(posedge clk)
    begin: state_FFs
        current_state <= next_state;
    end // state_FFS

endmodule

module Audiodoortip(
    input wire clk,
    input wire doorclip,
    input wire idriving,
    output reg [5:0]doorsig,
    output reg doorsigcontrol
);
reg [5:0] current_state, next_state;
reg dooropened;
localparam  S_LOAD_static    = 5'd0,
            S_LOAD_waiting   = 5'd1,
	    S_LOAD_casting   = 5'd2,
	    S_LOAD_beginning   = 5'd3;
always @(*)
begin: state_table    
case (current_state)
S_LOAD_static:begin
	if(idriving&doorclip)
	    next_state =S_LOAD_casting;
 	else
	    next_state =S_LOAD_static;
end
S_LOAD_waiting :begin
	if(!doorclip)
	    next_state =S_LOAD_static;
 	else
	    next_state =S_LOAD_waiting;
end
S_LOAD_casting:begin
	next_state =S_LOAD_waiting;
end
S_LOAD_beginning:begin
	next_state =S_LOAD_static;
end
default:next_state =S_LOAD_beginning;
endcase
end

always @(*)
    begin: enable_signals
	doorsigcontrol=1'b0;
	doorsig=5'd0;
	case (current_state)
		S_LOAD_casting: begin
			doorsigcontrol=1'b1;
			if(dooropened)
				doorsig=5'd9;//closing door
			else
				doorsig=5'd10;//opening door
		end
	endcase
    end

always@(posedge clk)
    begin: state_FFs
        current_state <= next_state;
	if(current_state==S_LOAD_casting)
	    dooropened<=!dooropened;
	else if(current_state==S_LOAD_beginning)
	    dooropened<=0;
    end // state_FFS
endmodule

module driving_control(
    input wire clk,
    input wire inext,
    input wire idriving,
    input wire resetn,
    input wire iwithdraw,
    output reg soundmode,
    output reg voi,
    output reg[5:0] outaudio,
    output reg[2:0] videoset,
    output reg[5:0] vn1,
    output reg[5:0] vn2,
	output wire [3:0]audioshow
    );
    parameter Aaddress=5;
    reg driving_stop;
    reg [5:0] current_state, next_state;
    reg [Aaddress:0] firstaudio;
    reg [Aaddress:0] audio;
	assign audioshow=(audio%16);
    localparam  S_LOAD_Sleep    = 5'd0,
                S_LOAD_Readystart   = 5'd1,
                S_LOAD_Readyend  = 5'd2,
                S_LOAD_Driving   = 5'd3,
				S_LOAD_Casting   = 5'd4,
				S_LOAD_Wating =5'd5,
				S_LOAD_Withdraw =5'd6,
				S_LOAD_Withdrawwait =5'd7,
				S_LOAD_Videoon =5'd8,
				S_LOAD_Videooff =5'd9;
    // Next state logic aka our state table
	always@(*)
	begin: state_table
    	case (current_state)
	S_LOAD_Sleep: begin
		if(idriving&inext)
			next_state =S_LOAD_Videoon;
		else 
			next_state =S_LOAD_Sleep;
	end
	S_LOAD_Readystart: begin
		if(!inext)
			next_state = S_LOAD_Driving;
		else
			next_state =S_LOAD_Readystart;
	end
	S_LOAD_Videoon: begin
		next_state = S_LOAD_Readystart;
	end
	S_LOAD_Driving:begin
		if(!idriving&resetn)
			next_state =S_LOAD_Videooff;
		else if(idriving&inext)
			next_state = S_LOAD_Casting;
		else if(idriving&iwithdraw)
			next_state = S_LOAD_Withdraw;
		else
			next_state = S_LOAD_Driving;
	end
    S_LOAD_Casting: begin
		next_state = S_LOAD_Wating;
	end
	S_LOAD_Wating: begin
		if (driving_stop)
			next_state =S_LOAD_Readyend;
		else if(!inext)
			next_state =S_LOAD_Driving;
		else
			next_state = S_LOAD_Wating;
	end
	S_LOAD_Withdraw: begin
		next_state = S_LOAD_Withdrawwait;
	end
	S_LOAD_Withdrawwait: begin
		if(!iwithdraw)
			next_state =S_LOAD_Driving;
		else
			next_state = S_LOAD_Withdrawwait;
	end
	S_LOAD_Videooff: begin
		next_state =S_LOAD_Sleep;
	end
    S_LOAD_Readyend: begin
		if(!idriving&resetn)
			next_state =S_LOAD_Videooff;
	  	else
			next_state =S_LOAD_Readyend;
	end
        default: next_state = S_LOAD_Videooff;
        endcase
    end // state_table


    // Output logic aka all of our datapath control signals
    always @(*)
    begin: enable_signals
        // By default make all our signals 0
	driving_stop=1'b0;
	firstaudio=0;
	voi=1'b0;
	vn1=5'b0;
	vn2=5'b0;
	videoset=3'b0;
	soundmode=1'b1;
	case (current_state)
	S_LOAD_Wating:begin
		if(audio==8)
			driving_stop=1'b1;
	end
	S_LOAD_Casting: begin
		outaudio=firstaudio+audio;
		voi=1'b1;
		if(audio%2==1) begin
			videoset=3'd2;
			vn1=(audio/2)+1;
		end
		else begin
			videoset=3'd1;
			vn1=(audio/2)+1;
			vn2=5'd4;
		end
	end
	S_LOAD_Videoon:begin
		videoset=3'd4;
	end
	S_LOAD_Videooff:
		videoset=3'd3;
	S_LOAD_Sleep: soundmode=1'b0;
	S_LOAD_Withdraw: begin 
		soundmode=1'b0;
		if(audio%2==1) begin
			videoset=3'd2;
			vn1=(audio/2)+1;
		end
		else begin
			videoset=3'd1;
			vn1=(audio/2)+1;
			vn2=5'd4;
		end
	end
	S_LOAD_Withdrawwait: soundmode=1'b0;
	endcase
    end // enable_signals
    // current_state registers
    always@(posedge clk)
    begin: state_FFs
        current_state <= next_state;
        if(next_state==S_LOAD_Readystart|next_state==S_LOAD_Sleep)
			audio<=0;
		else if(current_state==S_LOAD_Casting)
			audio<=audio+1;
		else if(next_state==S_LOAD_Withdraw) begin
			if(audio)
				audio<=audio-1;
			else
				audio<=0;
		end
    end // state_FFS
endmodule

module Hex_decoder(X,H);
input wire [3:0]X;
output reg [6:0]H;
 always@(*)
  begin 
    case(X)
      4'b0000: H = 7'b1000000; // '0'
      4'b0001: H = 7'b1111001; // '1'
      4'b0010: H = 7'b0100100; // '2'
      4'b0011: H = 7'b0110000; // '3'
      4'b0100: H = 7'b0011001; // '4'
      4'b0101: H = 7'b0010010; // '5'
      4'b0110: H = 7'b0000010; // '6'
      4'b0111: H = 7'b1111000; // '7'
      4'b1000: H = 7'b0000000; // '8'
      4'b1001: H = 7'b0010000; // '9'
      4'b1010: H = 7'b0001000; // 'A'
      4'b1011: H = 7'b0000011; // 'B'
      4'b1100: H = 7'b1000110; // 'C'
      4'b1101: H = 7'b0100001; // 'D'
      4'b1110: H = 7'b0000110; // 'E'
      4'b1111: H = 7'b0001110; // 'F'
      default:  H = 7'b1111111; // Invalid input
    endcase
  end
endmodule
