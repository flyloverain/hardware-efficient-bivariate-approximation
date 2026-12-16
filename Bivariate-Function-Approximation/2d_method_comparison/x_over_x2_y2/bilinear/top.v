`timescale 1ns / 1ps 

//iw: 8bits 
//cxy: 4bits (1,-1,4) 
//cx: 5bits (1,-2,6) 
//cy: 7bits (1,-1,7) 
//c: 10bits (0,-1,11) 


module top(
	input	[8:0]	x,
	input	[8:0]	y,
	//z: 8bits (0,0,8) 
	output	[7:0]	z
	);

	wire		[3:0]	cxy	;	
	wire		[4:0]	cx	;	
	wire		[6:0]	cy	;	
	wire		[9:0]	c	;		

	store  store_1(
	.x         (x[7:5]),
	.y         (y[7:5]),
	.cxy       (cxy),
	.cx        (cx),
	.cy        (cy),
	.c         (c)
	);

	//cxy: 4bits (1,-1,4) 
	//cx: 5bits (1,-2,6) 
	//cy: 7bits (1,-1,7) 
	//c: 10bits (0,-1,11) 
	//z: 8bits (0,0,8) 
	
	compute_x compute_1(
	.x         (x[4:0]),
	.y         (y[6:0]),
	.cxy       (cxy),
	.cx        (cx),
	.cy        (cy),
	.c         (c),
	.z         (z)
	);
	
endmodule