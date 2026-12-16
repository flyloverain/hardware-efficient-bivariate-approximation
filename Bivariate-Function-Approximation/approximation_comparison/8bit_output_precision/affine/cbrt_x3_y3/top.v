`timescale 1ns / 1ps 

//iw: 8bits 
//a: 7bits (0,0,7) 
//b: 7bits (0,0,7) 
//c: 14bits (0,2,12) 


module top(
	input	[8:0]	x,
	input	[8:0]	y,
	//z: 10bits (0,2,8) 
	output	[9:0]	z
	);

	wire		[6:0]	cx	;	
	wire		[6:0]	cy	;	
	wire		[13:0]	c	;	

	store  store_1(
	.x         (x[7:5]),
	.y         (y[7:5]),
	.cx        (cx),
	.cy        (cy),
	.c         (c)
	);

	//cx: 7bits (0,0,7) 
	//cy: 7bits (0,0,7) 
	//c: 14bits (0,2,12) 
	//z: 10bits (0,2,8)
	
	compute_x compute_1(
	.x         (x[4:0]),
	.y         (y[4:0]),
	.cx        (cx),
	.cy        (cy),
	.c         (c),
	.z         (z)
	);
	
endmodule