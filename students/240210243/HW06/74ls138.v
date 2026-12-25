module ls138(A,B,C,G1,G2A,G2B,Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7);
	input A,B,C;					// 地址输入，A 为最低位，C 为最高位
	input G1,G2A,G2B;				// 使能端：G1 高有效，G2A、G2B 低有效
	output reg Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7;		// 八个输出，低电平有效

	always@(A or B or C or G1 or G2A or G2B)
	begin
		if((G1==1'b1)&&(G2A==1'b0)&&(G2B==1'b0))
		begin
			case({C,B,A})
				3'b000: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0}=8'b1111_1110;
				3'b001: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0}=8'b1111_1101;
				3'b010: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0}=8'b1111_1011;
				3'b011: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0}=8'b1111_0111;
				3'b100: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0}=8'b1110_1111;
				3'b101: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0}=8'b1101_1111;
				3'b110: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0}=8'b1011_1111;
				3'b111: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0}=8'b0111_1111;
				default: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0}=8'b1111_1111;
			endcase
		end
		else
			{Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0}=8'b1111_1111;	// 禁止时全部输出高电平
	end
endmodule