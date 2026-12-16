`timescale 1ns / 1ps 

//iw: 8bits 
//a: 9bits (1,3,5) 
//b: 8bits (1,-1,8) 
//c: 13bits (1,1,11) 


module top(
	input	[8:0]	x,
	input	[8:0]	y,
	//z: 10bits (1,1,8) 
	output	[9:0]	z
	);

	wire		[8:0]	cx	;	
	wire		[7:0]	cy	;	
	wire		[12:0]	c	;	

	store  store_1(
	.x         (x[7:3]),
	.y         (y[7:5]),
	.cx        (cx),
	.cy        (cy),
	.c         (c)
	);

	//cx: 9bits (1,3,5) 
	//cy: 8bits (1,-1,8) 
	//c: 13bits (1,1,11) 
	//z: 10bits (1,1,8) 
	
	compute_x compute_1(
	.x         (x[2:0]),
	.y         (y[5:0]),
	.cx        (cx),
	.cy        (cy),
	.c         (c),
	.z         (z)
	);
	
endmodule