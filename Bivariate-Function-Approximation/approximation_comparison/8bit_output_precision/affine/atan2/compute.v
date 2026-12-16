`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/07/08 10:28:16
// Design Name: 
// Module Name: compute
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


module compute(
    input	[5:0]   x,
	input	[5:0]	y,
	input 	[5:0]	cx,
	input 	[5:0]	cy,
	input 	[12:0]	c,
	output  [8:0]   z
    );
    
	
	wire		[4:0]	 cyp;
	assign		cyp	=	cy[5]? ~cy[4:0]+1	:	cy[4:0];

	wire		[11:0]	 ctx	;
	assign		ctx	=	x[5:0]	*	cx	;

	wire		[13:0]	 ctx_t	;
	assign		ctx_t	=	{4'b0,ctx[11:2]};

	wire		[10:0]	 cty	;
	assign		cty	=	y[5:0]	*	cyp	;

	wire		[14:0]	 ctyn	;
	assign		ctyn	=	cy[5]? ~{4'b0,cty}+1	:	{4'b0,cty};

	wire		[13:0]	 cty_t	;
	assign		cty_t	=	ctyn[14:1];

	wire		[13:0]	 ob	;
	assign		ob	=	ctx_t	+	cty_t	+	{c,1'b0};

	wire		[9:0]	 ob_t	;
	assign		ob_t	=	ob[13:4]	+	1'b1;

	assign		z	=	ob_t[9:1]	;
    
    
endmodule
