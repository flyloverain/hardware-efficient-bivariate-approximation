`timescale 1ns / 1ps 

//iw: 8bits 
//a: 6bits (0,-1,7) 
//b: 6bits (1,-1,6) 
//c: 13bits (0,1,12) 


module top(
	input	[8:0]	x,
	input	[8:0]	y,
	//z: 9bits (0,1,8) 
	output	[8:0]	z
	);

	wire		[5:0]	cx	;	
	wire		[5:0]	cy	;	
	wire		[12:0]	c	;	

	store  store_1(
	.x         (x[7:6]),
	.y         (y[7:5]),
	.cx        (cx),
	.cy        (cy),
	.c         (c)
	);

	//cx: 6bits (0,-1,7) 
	//cy: 6bits (1,-1,6) 
	//c: 13bits (0,1,12) 
	//z: 9bits (0,1,8) 
	
	compute compute_1(
	.x         (x[5:0]),
	.y         (y[5:0]),
	.cx        (cx),
	.cy        (cy),
	.c         (c),
	.z         (z)
	);
	
endmodule