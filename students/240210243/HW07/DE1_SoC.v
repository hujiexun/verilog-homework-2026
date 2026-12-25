`timescale 1ms/1us
module DE1_SoC(KEY_N,LEDR,HEX0_N);
	input [3:0] KEY_N;
	output [9:0] LEDR;
	output [6:0] HEX0_N;
	wire key,clk1hz,clk2hz,cout,a,b,c,d,e,f,g;
	wire [9:0] q;
	wire [3:0] bcd;
	reg por;

	assign key=~KEY_N[0];
	assign bcd=q[0]?4'd0:(q[1]?4'd1:(q[2]?4'd2:4'd0));
	assign HEX0_N=~{g,f,e,d,c,b,a};
	assign LEDR[0]=q[1]?clk1hz:(q[2]?clk2hz:1'b0);
	assign LEDR[9:1]=9'b0;

	initial
	begin
		por=1'b1;
		#1 por=1'b0;
	end

	cd4017 u4017(key,q[3]|por,1'b0,cout,q);
	cd4511 u4511(bcd[0],bcd[1],bcd[2],bcd[3],a,b,c,d,e,f,g);
	clk_gen_o #(1000,500) u1hz(clk1hz);
	clk_gen_o #(500,250) u2hz(clk2hz);
endmodule
