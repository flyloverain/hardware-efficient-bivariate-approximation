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
	input 	[4:0]	cx,
	input	[4:0]	cy,
	input 	[11:0]	c,
	output  [9:0]   z
    );
    
    wire		[9:0]	 ctx	;
	assign		ctx	=	x[4:0]	*	cx	;

	wire		[12:0]	 ctx_t	;
	assign		ctx_t	=	{5'b0,ctx[9:2]};

	wire		[9:0]	 cty	;
	assign		cty	=	y[4:0]	*	cy	;

	wire		[12:0]	 cty_t	;
	assign		cty_t	=	{5'b0,cty[9:2]};

	wire		[12:0]	 ob	;
	assign		ob	=	ctx_t	+	cty_t	+	{c,1'b0};

	wire		[10:0]	 ob_t	;
	assign		ob_t	=	ob[12:2]	+	1'b1;

	assign		z	=	ob_t[10:1]	;
    
    
    
endmodule
