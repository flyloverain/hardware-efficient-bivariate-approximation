`timescale 1ns / 1ps 

//iw: 8bits 
//cx: 6bits (0,0,6) 
//cy: 6bits (0,0,6) 
//c: 11bits (0,1,10) 


module top(
	input	[8:0]	x,
	input	[8:0]	y,
	//z: 9bits (0,1,8) 
	output	[8:0]	z
	);

	wire		[5:0]	cx	;	
	wire		[5:0]	cy	;	
	wire		[10:0]	c	;	

	store  store_1(
	.x         (x[7:5]),
	.y         (y[7:5]),
	.cx        (cx),
	.cy        (cy),
	.c         (c)
	);

	//cx: 6bits (0,0,6) 
	//cy: 6bits (0,0,6) 
	//c: 11bits (0,1,10) 
	//z: 9bits (0,1,8)  
	
	compute_x compute_1(
	.x         (x[4:0]),
	.y         (y[4:0]),
	.cx        (cx),
	.cy        (cy),
	.c         (c),
	.z         (z)
	);
	
endmodule