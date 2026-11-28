module one2fourdemux(w,s,f0,f1,f2,f3);
	input w;
	input [0:1]s; //selector is a 2-bit input array
	output f0,f1,f2,f3;
	reg f0,f1,f2,f3; //outputs are 1-bit registers 
	
	always @(w or s)
		begin	
			if (s==0)	//if s= 00 output f0
				begin 	//everything else set to 0
					f0 = w;
					f1 = 0;
					f2 = 0;
					f3 = 0;
				end
			else if (s==1)	//if s= 01 output f1
				begin 		//everything else set to 0
					f0 = 0;
					f1 = w;
					f2 = 0;
					f3 = 0;
				end
			else if (s==2)	//if s= 10 output f2
				begin 		//everything else set to 0
					f0 = 0;
					f1 = 0;
					f2 = w;
					f3 = 0;
				end
			else if (s==3)	//if s= 11 output f3
				begin 		//everything else set to 0
					f0 = 0;
					f1 = 0;
					f2 = 0;
					f3 = w;
				end
		end			//end always block
endmodule			//end module