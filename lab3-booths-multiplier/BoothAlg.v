module BoothAlg(Xin, Yin, UV, Clock, Start, Finish, X, Y);
	input Clock;//create clock value
	input [4:0] Xin,Yin;//create external registes
	input Start;
	output [9:0] UV;//output register for X*Y
	output Finish;//flag to set to 1(indicate when done)
	output [4:0] X, Y;
	reg [9:0] UV; 
	reg [2:0] Count;
	//initial Count = 0;//initialize count to zero
	reg Y_1;
	//initial Y_1 = 1'b0;//initialize 
	reg Finish;
	reg [4:0] Y;
	reg [4:0] X;

	//assign X_comp = ~Xin + 1'b1;//create 2s complement of Xin
	always@(posedge Clock)
	begin
		if(!Start)
		begin
			Y = Yin;
			X = Xin;
			Count = 0;
			Finish = 0;
			UV = 0;
		end
		else if(Count < 5)
		begin
			if(Y[0] && !Y_1)
			begin
				UV[9:5] = UV[9:5] + ~X + 1'b001;//X_comp
			end
			else if(!Y[0] && Y_1)
			begin
				UV[9:5] = UV[9:5] + X;
			end
				UV = UV >> 1; //arithmetic shift right: maintain sign bit
				UV[9] = UV[8];
				Y_1 = Y[0];
				Y = {Y[0] , Y[4:1]}; //ror
				Count = Count + 1;
		end
			else 
					Finish = 1;
	end
endmodule