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
    input	[1:0]   x,
	input	[2:0]	y,
	input 	[7:0]	cxy,
	input 	[6:0]	cx,
	input	[6:0]	cy,
	input 	[12:0]	c,
	output  [8:0]   z
    );
    
    wire		[6:0]	 cxyp;
	assign		cxyp	=	cxy[7]? ~cxy[6:0]+1	:	cxy[6:0];

	wire		[5:0]	 cyp;
	assign		cyp	=	cy[6]? ~cy[5:0]+1	:	cy[5:0];

	wire		[5:0]	 cxp;
	assign		cxp	=	cx[6]? ~cx[5:0]+1	:	cx[5:0];

	wire		[7:0]	 ctx	;
	assign		ctx	=	x[1:0]	*	cxp	;

	wire		[11:0]	 ctxn	;
	assign		ctxn	=	cx[6]? ~{4'b0,ctx}+1	:	{4'b0,ctx};

	wire		[11:0]	 ctx_t	;
	assign		ctx_t	=	ctxn[11:0];

	wire		[8:0]	 cty	;
	assign		cty	=	y[2:0]	*	cyp	;

	wire		[11:0]	 ctyn	;
	assign		ctyn	=	cy[6]? ~{3'b0,cty}+1	:	{3'b0,cty};

	wire		[11:0]	 cty_t	;
	assign		cty_t	=	ctyn[11:0];

	wire		[11:0]	 ctxy	;
	assign		ctxy	=	x[1:0]	*	y[2:0]	*cxyp	;

	wire		[17:0]	 ctxyn	;
	assign		ctxyn	=	cxy[7]? ~{6'b0,ctxy}+1	:	{6'b0,ctxy};

	wire		[11:0]	 ctxy_t	;
	assign		ctxy_t	=	ctxyn[17:6];

	wire		[11:0]	 ob	;
	assign		ob	=	ctxy_t	+	ctx_t	+	cty_t	+	c;

	wire		[9:0]	 ob_t	;
	assign		ob_t	=	ob[11:2]	+	1'b1;
	
	wire        carry_bit;
	assign      carry_bit = ob[11]? (ob[2]&(|ob[1:0])) : ob[2];

	assign		z	=	ob[11:3]+carry_bit	;
    
    
    
endmodule
