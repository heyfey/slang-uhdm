module top(input logic a, output logic [3:0] o = 4'h5, output logic p);
  assign p = o[0] ^ a;
  always_comb if (a) o = 4'h0;
endmodule
