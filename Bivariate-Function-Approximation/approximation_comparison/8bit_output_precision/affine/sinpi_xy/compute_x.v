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
    input	[0:0]   x,
	input	[2:0]	y,
	input 	[4:0]	cx,
	input	[6:0]	cy,
	input 	[11:0]	c,
	output  [9:0]   z
    );
    
    wire		[5:0]	 cyp;
	assign		cyp	=	cy[6]? ~cy[5:0]+1	:	cy[5:0];

	wire		[3:0]	 cxp;
	assign		cxp	=	cx[4]? ~cx[3:0]+1	:	cx[3:0];

	wire		[4:0]	 ctx	;
	assign		ctx	=	x[0:0]	*	cxp	;

	wire		[10:0]	 ctxn	;
	assign		ctxn	=	cx[4]? ~{6'b0,ctx}+1	:	{6'b0,ctx};

	wire		[10:0]	 ctx_t	;
	assign		ctx_t	=	ctxn[10:0];

	wire		[8:0]	 cty	;
	assign		cty	=	y[2:0]	*	cyp	;

	wire		[12:0]	 ctyn	;
	assign		ctyn	=	cy[6]? ~{4'b0,cty}+1	:	{4'b0,cty};

	wire		[12:0]	 cty_t	;
	assign		cty_t	=	ctyn[12:0];

	wire		[12:0]	 ob	;
	assign		ob	=	{ctx_t,2'b0}	+	cty_t	+	{c,1'b0};
	
	wire        carry_bit;
	assign      carry_bit = ob[12]? (ob[2]&(|ob[1:0])) : ob[2];

	assign		z	=	ob[12:3] + carry_bit;
    
    
    
endmodule
