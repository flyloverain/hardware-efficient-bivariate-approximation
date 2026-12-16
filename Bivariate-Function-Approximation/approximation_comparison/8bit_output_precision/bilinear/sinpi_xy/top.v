`timescale 1ns / 1ps 

//iw: 8bits 
//cxy: 8bits (1,6,1) 
//cx: 7bits (1,3,3) 
//cy: 7bits (1,3,3) 
//c: 13bits (1,1,11) 


module top(
	input	[8:0]	x,
	input	[8:0]	y,
	//z: 9bits (1,0,8) 
	output	[8:0]	z
	);

	wire		[7:0]	cxy	;	
	wire		[6:0]	cx	;	
	wire		[6:0]	cy	;	
	wire		[12:0]	c	;	

	store  store_1(
	.x         (x[7:2]),
	.y         (y[7:2]),
	.cxy       (cxy),
	.cx        (cx),
	.cy        (cy),
	.c         (c)
	);

	//cxy: 8bits (1,6,1) 
	//cx: 7bits (1,3,3) 
	//cy: 7bits (1,3,3) 
	//c: 13bits (1,1,11) 
	//z: 9bits (1,0,8) 
	
	compute_x compute_1(
	.x         (x[1:0]),
	.y         (y[2:0]),
	.cxy       (cxy),
	.cx        (cx),
	.cy        (cy),
	.c         (c),
	.z         (z)
	);
	
endmodule