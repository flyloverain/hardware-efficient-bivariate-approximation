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
    input	[2:0]   x,
	input	[5:0]	y,
	input 	[8:0]	cx,
	input	[7:0]	cy,
	input 	[12:0]	c,
	output  [9:0]   z
    );
    
    wire		[6:0]	 cyp;
	assign		cyp	=	cy[7]? ~cy[6:0]+1	:	cy[6:0];

	wire		[7:0]	 cxp;
	assign		cxp	=	cx[8]? ~cx[7:0]+1	:	cx[7:0];

	wire		[10:0]	 ctx	;
	assign		ctx	=	x[2:0]	*	cxp	;

	wire		[14:0]	 ctxn	;
	assign		ctxn	=	cx[8]? ~{4'b0,ctx}+1	:	{4'b0,ctx};

	wire		[12:0]	 ctx_t	;
	assign		ctx_t	=	ctxn[14:2];

	wire		[12:0]	 cty	;
	assign		cty	=	y[5:0]	*	cyp	;

	wire		[17:0]	 ctyn	;
	assign		ctyn	=	cy[7]? ~{5'b0,cty}+1	:	{5'b0,cty};

	wire		[12:0]	 cty_t	;
	assign		cty_t	=	ctyn[17:5];

	wire		[12:0]	 ob	;
	assign		ob	=	ctx_t	+	cty_t	+	c;
	
	wire		carrybit	;
	assign		carrybit = ob[2]&(|ob[1:0]);

	assign		z	=	ob[12:3] + carrybit;
    
    
    
endmodule
