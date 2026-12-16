`timescale 1ns / 1ps 

//iw: 8bits 
//cxy: 2bits (1,-1,2) 
//cx: 7bits (0,0,7) 
//cy: 7bits (0,0,7) 
//c: 13bits (0,2,11) 


module top(
	input	[8:0]	x,
	input	[8:0]	y,
	//z: 10bits (0,2,8) 
	output	[9:0]	z
	);

	wire		[1:0]	cxy	;	
	wire		[6:0]	cx	;	
	wire		[6:0]	cy	;	
	wire		[12:0]	c	;	

	store  store_1(
	.x         (x[7:5]),
	.y         (y[7:6]),
	.cxy       (cxy),
	.cx        (cx),
	.cy        (cy),
	.c         (c)
	);

	//cxy: 2bits (1,-1,2) 
	//cx: 7bits (0,0,7) 
	//cy: 7bits (0,0,7) 
	//c: 13bits (0,2,11) 
	//z: 10bits (0,2,8) 
	
	compute_x compute_1(
	.x         (x[4:0]),
	.y         (y[5:0]),
	.cxy       (cxy),
	.cx        (cx),
	.cy        (cy),
	.c         (c),
	.z         (z)
	);
	
endmodule