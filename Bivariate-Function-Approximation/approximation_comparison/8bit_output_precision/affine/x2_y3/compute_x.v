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
	input 	[8:0]	cx,
	input	[9:0]	cy,
	input 	[14:0]	c,
	output  [12:0]   z
    );
    
    wire		[12:0]	 ctx	;
	assign		ctx	=	x[3:0]	*	cx	;

	wire		[16:0]	 ctx_t	;
	assign		ctx_t	=	{4'b0,ctx[12:0]};

	wire		[11:0]	 cty	;
	assign		cty	=	y[1:0]	*	cy	;

	wire		[16:0]	 cty_t	;
	assign		cty_t	=	{5'b0,cty[11:0]};

	wire		[16:0]	 ob	;
	assign		ob	=	ctx_t	+	cty_t	+	{c,2'b0};

	wire		[13:0]	 ob_t	;
	assign		ob_t	=	ob[16:3]	+	1'b1;

	assign		z	=	ob_t[13:1]	;
    
    
    
endmodule
