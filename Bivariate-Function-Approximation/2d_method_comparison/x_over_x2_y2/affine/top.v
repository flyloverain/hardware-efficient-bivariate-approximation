`timescale 1ns / 1ps 

//iw: 8bits 
//cx: 4bits (1,-3,6) 
//cy: 6bits (1,-1,6) 
//c: 10bits (0,0,10) 


module top(
	input	[8:0]	x,
	input	[8:0]	y,
	//z: 8bits (0,0,8) 
	output	[7:0]	z
	);

	wire		[3:0]	cx	;	
	wire		[5:0]	cy	;	
	wire		[9:0]	c	;	

	store  store_1(
	.x         (x[7:5]),
	.y         (y[7:5]),
	.cx        (cx),
	.cy        (cy),
	.c         (c)
	);

	//cx: 4bits (1,-3,6) 
	//cy: 6bits (1,-1,6) 
	//c: 10bits (0,0,10) 
	//z: 8bits (0,0,8)  
	
	compute_x compute_1(
	.x         (x[5:0]),
	.y         (y[4:0]),
	.cx        (cx),
	.cy        (cy),
	.c         (c),
	.z         (z)
	);
	
endmodule