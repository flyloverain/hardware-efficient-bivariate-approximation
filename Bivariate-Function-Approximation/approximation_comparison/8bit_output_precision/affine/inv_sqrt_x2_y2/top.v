`timescale 1ns / 1ps 

//iw: 8bits 
//a: 7bits (1,-1,7) 
//b: 7bits (1,-1,7) 
//c: 11bits (0,0,11)


module top(
	input	[8:0]	x,
	input	[8:0]	y,
	//z: 8bits (0,0,8)  
	output	[7:0]	z
	);

	wire		[6:0]	cx	;	
	wire		[6:0]	cy	;	
	wire		[10:0]	c	;	

	store  store_1(
	.x         (x[7:5]),
	.y         (y[7:5]),
	.cx        (cx),
	.cy        (cy),
	.c         (c)
	);

	//cx: 7bits (1,-1,7) 
	//cy: 7bits (1,-1,7) 
	//c: 11bits (0,0,11) 
	//z: 8bits (0,0,8) 
	
	compute_x compute_1(
	.x         (x[4:0]),
	.y         (y[6:0]),
	.cx        (cx),
	.cy        (cy),
	.c         (c),
	.z         (z)
	);
	
endmodule