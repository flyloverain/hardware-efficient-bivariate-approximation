`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/07/13 16:06:08
// Design Name: 
// Module Name: compute_x
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module compute_x(
    input	[4:0]   x,
	input	[6:0]	y,
	input 	[3:0]	cxy,
	input 	[4:0]	cx,
	input	[6:0]	cy,
	input 	[9:0]	c,
	output  [7:0]   z
    );
    
    wire		[2:0]	 cxyp;
	assign		cxyp	=	cxy[3]? ~cxy[2:0]+1	:	cxy[2:0];

	wire		[5:0]	 cyp;
	assign		cyp	=	cy[6]? ~cy[5:0]+1	:	cy[5:0];

	wire		[3:0]	 cxp;
	assign		cxp	=	cx[4]? ~cx[3:0]+1	:	cx[3:0];

	wire		[8:0]	 ctx	;
	assign		ctx	=	x[4:0]	*	cxp	;

	wire		[13:0]	 ctxn	;
	assign		ctxn	=	cx[4]? ~{5'b0,ctx}+1	:	{5'b0,ctx};

	wire		[10:0]	 ctx_t	;
	assign		ctx_t	=	ctxn[13:3];

	wire		[12:0]	 cty	;
	assign		cty	=	y[6:0]	*	cyp	;

	wire		[14:0]	 ctyn	;
	assign		ctyn	=	cy[6]? ~{2'b0,cty}+1	:	{2'b0,cty};

	wire		[10:0]	 cty_t	;
	assign		cty_t	=	ctyn[14:4];

	wire		[14:0]	 ctxy	;
	assign		ctxy	=	x[4:0]	*	y[6:0]	*cxyp	;

	wire		[19:0]	 ctxyn	;
	assign		ctxyn	=	cxy[3]? ~{5'b0,ctxy}+1	:	{5'b0,ctxy};

	wire		[10:0]	 ctxy_t	;
	assign		ctxy_t	=	ctxyn[19:9];

	wire		[10:0]	 ob	;
	assign		ob	=	ctxy_t	+	ctx_t	+	cty_t	+	c;

	wire		[8:0]	 ob_t	;
	assign		ob_t	=	ob[10:2]	+	1'b1;

	assign		z	=	ob_t[8:1]	;
  
endmodule
