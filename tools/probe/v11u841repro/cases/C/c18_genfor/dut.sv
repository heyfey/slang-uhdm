module top(input [7:0] in, input inv, output [7:0] out);
  for (genvar i = 0; i < 2; i++) begin : g
    and A[i*4+3:i*4] (out[i*4+3:i*4], in[i*4+3:i*4], inv);
  end
endmodule
