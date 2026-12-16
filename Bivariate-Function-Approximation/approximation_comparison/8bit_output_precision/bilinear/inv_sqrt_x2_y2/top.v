`timescale 1ns / 1ps 

//iw: 8bits 
//cxy: 3bits (0,-1,4) 
//cx: 6bits (1,-1,6) 
//cy: 6bits (1,-1,6) 
//c: 11bits (0,0,11) 


module top(
	input	[8:0]	x,
	input	[8:0]	y,
	//z: 8bits (0,0,8) 
	output	[7:0]	z
	);

	wire		[2:0]	cxy	;	
	wire		[5:0]	cx	;	
	wire		[5:0]	cy	;	
	wire		[10:0]	c	;	

	store  store_1(
	.x         (x[7:6]),
	.y         (y[7:6]),
	.cxy       (cxy),
	.cx        (cx),
	.cy        (cy),
	.c         (c)
	);

	//cxy: 3bits (0,-1,4) 
	//cx: 6bits (1,-1,6) 
	//cy: 6bits (1,-1,6) 
	//c: 11bits (0,0,11) 
	//z: 8bits (0,0,8) 
	
	compute_x compute_1(
	.x         (x[5:0]),
	.y         (y[6:0]),
	.cxy       (cxy),
	.cx        (cx),
	.cy        (cy),
	.c         (c),
	.z         (z)
	);
	
endmodule