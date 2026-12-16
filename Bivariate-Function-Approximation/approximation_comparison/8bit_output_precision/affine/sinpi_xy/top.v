`timescale 1ns / 1ps 

//iw: 8bits 
//a: 5bits (1,3,1) 
//b: 7bits (1,3,3) 
//c: 12bits (1,1,10) 


module top(
	input	[8:0]	x,
	input	[8:0]	y,
	//z: 10bits (1,1,8) 
	output	[9:0]	z
	);

	wire		[4:0]	cx	;	
	wire		[6:0]	cy	;	
	wire		[11:0]	c	;	

	store  store_1(
	.x         (x[7:1]),
	.y         (y[7:2]),
	.cx        (cx),
	.cy        (cy),
	.c         (c)
	);

	//cx: 5bits (1,3,1) 
	//cy: 7bits (1,3,3) 
	//c: 12bits (1,1,10) 
	//z: 10bits (1,1,8) 
	
	compute_x compute_1(
	.x         (x[0]),
	.y         (y[2:0]),
	.cx        (cx),
	.cy        (cy),
	.c         (c),
	.z         (z)
	);
	
endmodule