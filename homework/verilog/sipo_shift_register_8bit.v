module atebitcereal(A,B,Clk,Clr,Q);
	input A,B,Clk,Clr;
	output [0:7] Q;
	reg [0:7] Q;
	
				always@(posedge Clk or negedge Clr)
				begin
				if(Clr==0)
					Q<=0;
				else
					begin
						if (Clk==0)
							Q<=Q;
						else
							begin
								if (A==1 && B==1)
									Q[0:7]<={A,Q[0:6]};
								else
									Q[0:7]<={1'b0,Q[0:6]};
					end
				end
		end
endmodule
