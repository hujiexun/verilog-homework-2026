module clk_gen_o(clk_in,clk_out);
	input clk_in;
	output reg clk_out;
	parameter N=25000000;
	reg [24:0] cnt;
	initial begin
		cnt=0;
		clk_out=0;
	end
	always@(posedge clk_in)
	begin
		if(cnt==N-1)
		begin
			cnt<=0;
			clk_out<=~clk_out;
		end
		else cnt<=cnt+1;
	end
endmodule
