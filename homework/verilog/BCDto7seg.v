module BCDto7seg(BCDin,x);
	input [0:3] BCDin;
	output [0:6] x;
	reg [0:6] x;
	always @(BCDin)
		begin
			case(BCDin)
				0: x=7'b0000001; 	//zero input
				1: x=7'b1001111;	//one input
				2: x=7'b0010010;	//two input
				3: x=7'b0000110;	//three input
				4: x=7'b1001100;	//four input
				5: x=7'b0100100;	//five input
				6: x=7'b0100000;	//six input
				7: x=7'b0001111;	//seven input
				8: x=7'b0000000;	//eight input
				9: x=7'b0000100;	//nine input
				default: x=7'b1111111;//ten input
			endcase
		end
	endmodule
				