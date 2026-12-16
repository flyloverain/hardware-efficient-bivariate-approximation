`timescale 1ns / 1ps 

//iw: 8bits 
//cx: 9bits (0,5,4) 
//cy: 10bits (0,6,4) 
//c: 15bits (0,5,10) 


module top(
	input	[8:0]	x,
	input	[8:0]	y,
	//z: 13bits (0,5,8) 
	output	[12:0]	z
	);

	wire		[8:0]	cx	;	
	wire		[9:0]	cy	;	
	wire		[14:0]	c	;	

	store  store_1(
	.x         (x[7:2]),
	.y         (y[7:2]),
	.cx        (cx),
	.cy        (cy),
	.c         (c)
	);

	//cx: 9bits (0,5,4) 
	//cy: 10bits (0,6,4) 
	//c: 15bits (0,5,10) 
	//z: 13bits (0,5,8)   
	
	compute_x compute_1(
	.x         (x[3:0]),
	.y         (y[1:0]),
	.cx        (cx),
	.cy        (cy),
	.c         (c),
	.z         (z)
	);
	
endmodule