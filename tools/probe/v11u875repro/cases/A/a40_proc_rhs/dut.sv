module top(input [10:0] v, input w, output logic [3:0] o);
  parameter [3:0] P = 8;
  always_comb o = P;
endmodule
