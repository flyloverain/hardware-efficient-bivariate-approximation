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
	input	[4:0]	y,
	input 	[1:0]	cxy,
	input 	[5:0]	cx,
	input	[4:0]	cy,
	input 	[12:0]	c,
	output  [9:0]   z
    );
    
    wire		[0:0]	 cxyp;
	assign		cxyp	=	cxy[1]? ~cxy[0:0]+1	:	cxy[0:0];

	wire		[10:0]	 ctx	;
	assign		ctx	=	x[4:0]	*	cx	;

	wire		[12:0]	 ctx_t	;
	assign		ctx_t	=	{5'b0,ctx[10:3]};

	wire		[9:0]	 cty	;
	assign		cty	=	y[4:0]	*	cy	;

	wire		[12:0]	 cty_t	;
	assign		cty_t	=	{5'b0,cty[9:2]};

	wire		[10:0]	 ctxy	;
	assign		ctxy	=	x[4:0]	*	y[4:0]	*cxyp	;

	wire		[18:0]	 ctxyn	;
	assign		ctxyn	=	cxy[1]? ~{8'b0,ctxy}+1	:	{8'b0,ctxy};

	wire		[12:0]	 ctxy_t	;
	assign		ctxy_t	=	ctxyn[18:6];

	wire		[12:0]	 ob	;
	assign		ob	=	ctxy_t	+	ctx_t	+	cty_t	+	c;

	wire		[10:0]	 ob_t	;
	assign		ob_t	=	ob[12:2]	+	1'b1;

	assign		z	=	ob_t[10:1]	;
    
    
    
endmodule
