module top(output logic [7:0] o);
  parameter P = 4'b1x0x;
  always_comb o = P;
endmodule
