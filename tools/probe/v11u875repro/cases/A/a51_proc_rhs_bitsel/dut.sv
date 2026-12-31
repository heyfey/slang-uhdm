module top(input [10:0] v, input w, output logic o);
  parameter [3:0] P = 8;
  always_comb o = v[P];
endmodule
