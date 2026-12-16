`timescale 1ns / 1ps 

//iw: 8bits 
//cxy: 7bits (0,6,1) 
//cx: 10bits (0,5,5) 
//cy: 9bits (0,6,3) 
//c: 16bits (0,5,11) 


module top(
	input	[8:0]	x,
	input	[8:0]	y,
	//z: 13bits (0,5,8) 
	output	[12:0]	z
	);

	wire		[6:0]	cxy	;	
	wire		[9:0]	cx	;	
	wire		[8:0]	cy	;	
	wire		[15:0]	c	;			

	store  store_1(
	.x         (x[7:3]),
	.y         (y[7:2]),
	.cxy       (cxy),
	.cx        (cx),
	.cy        (cy),
	.c         (c)
	);

	//cxy: 7bits (0,6,1) 
	//cx: 10bits (0,5,5) 
	//cy: 9bits (0,6,3) 
	//c: 16bits (0,5,11) 
	//z: 13bits (0,5,8) 
	
	compute_x compute_1(
	.x         (x[3:0]),
	.y         (y[1:0]),
	.cxy       (cxy),
	.cx        (cx),
	.cy        (cy),
	.c         (c),
	.z         (z)
	);
	
endmodule