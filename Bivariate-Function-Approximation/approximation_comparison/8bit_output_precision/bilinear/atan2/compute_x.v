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
    input	[5:0]   x,
	input	[5:0]	y,
	input 	[3:0]	cxy,
	input 	[5:0]	cx,
	input	[8:0]	cy,
	input 	[12:0]	c,
	output  [8:0]   z
    );
    
    wire		[2:0]	 cxyp;
	assign		cxyp	=	cxy[3]? ~cxy[2:0]+1	:	cxy[2:0];

	wire		[7:0]	 cyp;
	assign		cyp	=	cy[8]? ~cy[7:0]+1	:	cy[7:0];

	wire		[11:0]	 ctx	;
	assign		ctx	=	x[5:0]	*	cx	;

	wire		[12:0]	 ctx_t	;
	assign		ctx_t	=	{4'b0,ctx[11:3]};

	wire		[13:0]	 cty	;
	assign		cty	=	y[5:0]	*	cyp	;

	wire		[17:0]	 ctyn	;
	assign		ctyn	=	cy[8]? ~{4'b0,cty}+1	:	{4'b0,cty};

	wire		[12:0]	 cty_t	;
	assign		cty_t	=	ctyn[17:5];

	wire		[14:0]	 ctxy	;
	assign		ctxy	=	x[5:0]	*	y[5:0]	*cxyp	;

	wire		[21:0]	 ctxyn	;
	assign		ctxyn	=	cxy[3]? ~{7'b0,ctxy}+1	:	{7'b0,ctxy};

	wire		[12:0]	 ctxy_t	;
	assign		ctxy_t	=	ctxyn[21:9];

	wire		[12:0]	 ob	;
	assign		ob	=	ctxy_t	+	ctx_t	+	cty_t	+	c;

	wire		[9:0]	 ob_t	;
	assign		ob_t	=	ob[12:3]	+	1'b1;

	assign		z	=	ob_t[9:1]	;
    
    
    
endmodule
