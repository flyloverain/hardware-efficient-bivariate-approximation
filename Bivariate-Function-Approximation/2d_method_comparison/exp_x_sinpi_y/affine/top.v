`timescale 1ns / 1ps 

//iw: 8bits 
//cx: 10bits (1,3,6) 
//cy: 10bits (1,5,4) 
//c: 14bits (1,3,10) 


module top(
	input	[8:0]	x,
	input	[8:0]	y,
	//z: 12bits (1,3,8) 
	output	[11:0]	z
	);

	wire		[9:0]	cx	;	
	wire		[9:0]	cy	;	
	wire		[13:0]	c	;	

	store  store_1(
	.x         (x[7:3]),
	.y         (y[7:2]),
	.cx        (cx),
	.cy        (cy),
	.c         (c)
	);

	//cx: 10bits (1,3,6) 
	//cy: 10bits (1,5,4) 
	//c: 14bits (1,3,10) 
	//z: 12bits (1,3,8) 
	
	compute_x compute_1(
	.x         (x[3:0]),
	.y         (y[1:0]),
	.cx        (cx),
	.cy        (cy),
	.c         (c),
	.z         (z)
	);
	
endmodule