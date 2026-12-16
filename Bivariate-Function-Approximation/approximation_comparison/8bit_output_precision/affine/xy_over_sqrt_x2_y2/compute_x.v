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
	input 	[5:0]	cx,
	input	[5:0]	cy,
	input 	[10:0]	c,
	output  [8:0]   z
    );
    
    wire		[10:0]	 ctx	;
	assign		ctx	=	x[4:0]	*	cx	;

	wire		[13:0]	 ctx_t	;
	assign		ctx_t	=	{4'b0,ctx[10:1]};

	wire		[10:0]	 cty	;
	assign		cty	=	y[4:0]	*	cy	;

	wire		[13:0]	 cty_t	;
	assign		cty_t	=	{4'b0,cty[10:1]};

	wire		[13:0]	 ob	;
	assign		ob	=	ctx_t	+	cty_t	+	{c,3'b0};

	wire		[9:0]	 ob_t	;
	assign		ob_t	=	ob[13:4]	+	1'b1;

	assign		z	=	ob_t[9:1]	;
    
endmodule
