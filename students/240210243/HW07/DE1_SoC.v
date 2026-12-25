module DE1_SoC(CLOCK_500Hz,KEY_N,LEDR,HEX0_N);
	input CLOCK_500Hz;
	input [3:0] KEY_N;
	output [9:0] LEDR;
	output [6:0] HEX0_N;
	wire key,a,b,c,d,e,f,g,clk1hz,clk2hz;
	wire [9:0] q;
	wire [3:0] bcd;
	assign key = ~KEY_N[0];
	assign bcd = q[0] ? 4'd0 : (q[1] ? 4'd1 : (q[2] ? 4'd2 : 4'd0));
	assign HEX0_N = ~{g,f,e,d,c,b,a};
	assign LEDR[0] = q[1] ? clk1hz : (q[2] ? clk2hz : 1'b0);
	assign LEDR[9:1] = 9'b0;
	cd4017 u4017 (.clk(key),.reset(q[3]),.inhibit(1'b0),.cout(),.q(q));
	cd4511 u4511 (.A(bcd[0]),.B(bcd[1]),.C(bcd[2]),.D(bcd[3]),.a(a),.b(b),.c(c),.d(d),.e(e),.f(f),.g(g));
	clk_gen_o #(.N(250)) u1hz (.clk_in(CLOCK_500Hz),.clk_out(clk1hz));
	clk_gen_o #(.N(125)) u2hz (.clk_in(CLOCK_500Hz),.clk_out(clk2hz));
endmodule
