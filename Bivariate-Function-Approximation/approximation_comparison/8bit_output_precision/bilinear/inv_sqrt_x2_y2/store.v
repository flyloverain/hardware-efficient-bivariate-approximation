`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/07/08 10:28:16
// Design Name: 
// Module Name: store
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module store(
    input	[1:0]   x,
	input	[1:0]	y,
	output 	[2:0]	cxy,
	output 	[5:0]	cx,
	output 	[5:0]	cy,
	output 	[10:0]	c
    );
    
    reg		[25:0]	coe1	;

	always@(*)
	begin
		case(y[1])
			1'b0	:	coe1	=	26'b010_110100_111000_01111110110;
			1'b1	:	coe1	=	26'b001_111000_111001_01101110101;
			default		:		coe1	=	26'b0;
		endcase
	end

	reg		[77:0]	coe2	;

	always@(*)
	begin
		case(y)
			2'b00	:	coe2	=	78'b110_101011_101011_10110100110___100_101110_110001_10011111111___011_110001_110101_10001110000;
			2'b01	:	coe2	=	78'b100_101101_101110_10110001111___100_101110_110010_10011110111___010_110010_110110_10001101000;
			2'b10	:	coe2	=	78'b011_110101_110001_10001110000___010_110110_110100_10000010111___011_110110_110110_01111000111;
			2'b11	:	coe2	=	78'b010_110110_110100_10001010110___010_110110_110110_10000000110___010_110110_110111_01111000010;
			default		:		coe2	=	78'b0;
		endcase
	end

	reg		[25:0]	coe	;

	always@(*)
	begin
		case(x)
			2'b00	:	coe	=	coe2[77:52];
			2'b01	:	coe	=	coe2[51:26];
			2'b10	:	coe	=	coe2[25:0];
			2'b11	:	coe	=	coe1[25:0];
			default		:		coe	=	26'b0;
		endcase
	end

	assign		cxy	=	coe[25:23]	;
	assign		cx	=	coe[22:17]	;
	assign		cy	=	coe[16:11]	;
	assign		c	=	coe[10:0]	;

    
endmodule
