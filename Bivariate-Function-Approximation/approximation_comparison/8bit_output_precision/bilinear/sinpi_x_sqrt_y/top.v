`timescale 1ns / 1ps 

//iw: 8bits 
//cxy: 4bits (1,1,2) 
//cx: 7bits (1,2,4) 
//cy: 7bits (1,-1,7) 
//c: 12bits (1,1,10) 


module top(
	input	[8:0]	x,
	input	[8:0]	y,
	//z: 10bits (1,1,8) 
	output	[9:0]	z
	);

	wire		[3:0]	cxy	;	
	wire		[6:0]	cx	;	
	wire		[6:0]	cy	;	
	wire		[11:0]	c	;	

	store  store_1(
	.x         (x[7:3]),
	.y         (y[7:6]),
	.cxy       (cxy),
	.cx        (cx),
	.cy        (cy),
	.c         (c)
	);

	//cxy: 4bits (1,1,2) 
	//cx: 7bits (1,2,4) 
	//cy: 7bits (1,-1,7) 
	//c: 12bits (1,1,10) 
	//z: 10bits (1,1,8) 
	
	compute_x compute_1(
	.x         (x[2:0]),
	.y         (y[6:0]),
	.cxy       (cxy),
	.cx        (cx),
	.cy        (cy),
	.c         (c),
	.z         (z)
	);
	
endmodule