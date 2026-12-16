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
    input	[3:0]   x,
	input	[1:0]	y,
	input 	[6:0]	cxy,
	input 	[9:0]	cx,
	input	[8:0]	cy,
	input 	[15:0]	c,
	output  [12:0]   z
    );
    
    wire		[13:0]	 ctx	;
	assign		ctx	=	x[3:0]	*	cx	;

	wire		[15:0]	 ctx_t	;
	assign		ctx_t	=	{4'b0,ctx[13:2]};

	wire		[10:0]	 cty	;
	assign		cty	=	y[1:0]	*	cy	;

	wire		[15:0]	 cty_t	;
	assign		cty_t	=	{5'b0,cty[10:0]};

	wire		[12:0]	 ctxy	;
	assign		ctxy	=	x[3:0]	*	y[1:0]	*cxy	;

	wire		[15:0]	 ctxy_t	;
	assign		ctxy_t	=	{9'b0,ctxy[12:6]};

	wire		[15:0]	 ob	;
	assign		ob	=	ctxy_t	+	ctx_t	+	cty_t	+	c;

	wire		[13:0]	 ob_t	;
	assign		ob_t	=	ob[15:2]	+	1'b1;

	assign		z	=	ob_t[13:1]	;

endmodule
