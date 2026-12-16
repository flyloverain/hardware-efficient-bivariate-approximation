`timescale 1ns / 1ps 

//iw: 8bits 
//cxy: 4bits (1,-2,5) 
//cx: 6bits (0,-1,7) 
//cy: 9bits (1,-1,9) 
//c: 13bits (0,1,12) 


module top(
	input	[8:0]	x,
	input	[8:0]	y,
	//z: 9bits (0,1,8) 
	output	[8:0]	z
	);

	wire		[3:0]	cxy	;	
	wire		[5:0]	cx	;	
	wire		[8:0]	cy	;	
	wire		[12:0]	c	;	

	store  store_1(
	.x         (x[7:5]),
	.y         (y[7:6]),
	.cxy       (cxy),
	.cx        (cx),
	.cy        (cy),
	.c         (c)
	);

	//cxy: 4bits (1,-2,5) 
	//cx: 6bits (0,-1,7) 
	//cy: 9bits (1,-1,9) 
	//c: 13bits (0,1,12) 
	//z: 9bits (0,1,8) 
	
	compute_x compute_1(
	.x         (x[5:0]),
	.y         (y[5:0]),
	.cxy       (cxy),
	.cx        (cx),
	.cy        (cy),
	.c         (c),
	.z         (z)
	);
	
endmodule