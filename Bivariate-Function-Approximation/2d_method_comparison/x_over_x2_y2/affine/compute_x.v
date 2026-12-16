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
	input	[4:0]	y,
	input 	[3:0]	cx,
	input	[5:0]	cy,
	input 	[9:0]	c,
	output  [7:0]   z
    );
    
    wire		[4:0]	 cyp;
	assign		cyp	=	cy[5]? ~cy[4:0]+1	:	cy[4:0];

	wire		[2:0]	 cxp;
	assign		cxp	=	cx[3]? ~cx[2:0]+1	:	cx[2:0];

	wire		[8:0]	 ctx	;
	assign		ctx	=	x[5:0]	*	cxp	;

	wire		[13:0]	 ctxn	;
	assign		ctxn	=	cx[3]? ~{5'b0,ctx}+1	:	{5'b0,ctx};

	wire		[11:0]	 ctx_t	;
	assign		ctx_t	=	ctxn[13:2];

	wire		[9:0]	 cty	;
	assign		cty	=	y[4:0]	*	cyp	;

	wire		[13:0]	 ctyn	;
	assign		ctyn	=	cy[5]? ~{4'b0,cty}+1	:	{4'b0,cty};

	wire		[11:0]	 cty_t	;
	assign		cty_t	=	ctyn[13:2];

	wire		[11:0]	 ob	;
	assign		ob	=	ctx_t	+	cty_t	+	{c,2'b0};

	wire		[8:0]	 ob_t	;
	assign		ob_t	=	ob[11:3]	+	1'b1;

	assign		z	=	ob_t[8:1]	;

endmodule
