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
	input	[6:0]	y,
	input 	[2:0]	cxy,
	input 	[5:0]	cx,
	input	[5:0]	cy,
	input 	[10:0]	c,
	output  [7:0]   z
    );
    
    wire		[4:0]	 cyp;
	assign		cyp	=	cy[5]? ~cy[4:0]+1	:	cy[4:0];

	wire		[4:0]	 cxp;
	assign		cxp	=	cx[5]? ~cx[4:0]+1	:	cx[4:0];

	wire		[10:0]	 ctx	;
	assign		ctx	=	x[5:0]	*	cxp	;

	wire		[13:0]	 ctxn	;
	assign		ctxn	=	cx[5]? ~{3'b0,ctx}+1	:	{3'b0,ctx};

	wire		[10:0]	 ctx_t	;
	assign		ctx_t	=	ctxn[13:3];

	wire		[11:0]	 cty	;
	assign		cty	=	y[6:0]	*	cyp	;

	wire		[13:0]	 ctyn	;
	assign		ctyn	=	cy[5]? ~{2'b0,cty}+1	:	{2'b0,cty};

	wire		[10:0]	 cty_t	;
	assign		cty_t	=	ctyn[13:3];

	wire		[15:0]	 ctxy	;
	assign		ctxy	=	x[5:0]	*	y[6:0]	*cxy	;

	wire		[10:0]	 ctxy_t	;
	assign		ctxy_t	=	{4'b0,ctxy[15:9]};

	wire		[10:0]	 ob	;
	assign		ob	=	ctxy_t	+	ctx_t	+	cty_t	+	c;

	wire		[8:0]	 ob_t	;
	assign		ob_t	=	ob[10:2]	+	1'b1;

	assign		z	=	ob_t[8:1]	;
    
    
    
endmodule
