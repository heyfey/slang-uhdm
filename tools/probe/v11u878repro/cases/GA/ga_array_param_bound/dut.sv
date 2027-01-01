module g8 #(parameter N = 4) (input [7:0] in, input inv, output [7:0] out);
  and A [1:0] (out[N-1:N-2], in[N-1:N-2], inv);
endmodule
module dut_top(input [7:0] in, input inv, output [7:0] out);
  g8 #(.N(8)) u(.in(in), .inv(inv), .out(out));
endmodule
