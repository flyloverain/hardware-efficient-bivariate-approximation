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
	input 	[9:0]	cx,
	input	[9:0]	cy,
	input 	[13:0]	c,
	output  [11:0]   z
    );
    
    wire		[8:0]	 cyp;
	assign		cyp	=	cy[9]? ~cy[8:0]+1	:	cy[8:0];

	wire		[8:0]	 cxp;
	assign		cxp	=	cx[9]? ~cx[8:0]+1	:	cx[8:0];

	wire		[12:0]	 ctx	;
	assign		ctx	=	x[3:0]	*	cxp	;

	wire		[17:0]	 ctxn	;
	assign		ctxn	=	cx[9]? ~{5'b0,ctx}+1	:	{5'b0,ctx};

	wire		[15:0]	 ctx_t	;
	assign		ctx_t	=	ctxn[17:2];

	wire		[10:0]	 cty	;
	assign		cty	=	y[1:0]	*	cyp	;

	wire		[15:0]	 ctyn	;
	assign		ctyn	=	cy[9]? ~{5'b0,cty}+1	:	{5'b0,cty};

	wire		[15:0]	 cty_t	;
	assign		cty_t	=	ctyn[15:0];

	wire		[15:0]	 ob	;
	assign		ob	=	ctx_t	+	cty_t	+	{c,2'b0};
	
	wire        carry_bit;
	assign      carry_bit = (ob[3]&(|ob[2:0]));

	assign		z	=	ob[15:4] +  carry_bit	;

endmodule
