`timescale 1ns / 1ps 

//iw: 8bits 
//cxy: 1bits (0,0,1) 
//cx: 5bits (0,0,5) 
//cy: 5bits (0,0,5) 
//c: 12bits (0,1,11) 


module top(
	input	[8:0]	x,
	input	[8:0]	y,
	//z: 9bits (0,1,8) 
	output	[8:0]	z
	);

	wire		[0:0]	cxy	;	
	wire		[4:0]	cx	;	
	wire		[4:0]	cy	;	
	wire		[11:0]	c	;	

	store  store_1(
	.x         (x[7:5]),
	.y         (y[7:5]),
	.cxy       (cxy),
	.cx        (cx),
	.cy        (cy),
	.c         (c)
	);

	//cxy: 1bits (0,0,1) 
	//cx: 5bits (0,0,5) 
	//cy: 5bits (0,0,5) 
	//c: 12bits (0,1,11) 
	//z: 9bits (0,1,8)  
	
	compute_x compute_1(
	.x         (x[4:0]),
	.y         (y[4:0]),
	.cxy       (cxy),
	.cx        (cx),
	.cy        (cy),
	.c         (c),
	.z         (z)
	);
	
endmodule