module top(input [10:0] v, input w, output logic [3:0] o);
  parameter [3:0] P = 8;
  always_comb case (P) 8: o = v[3:0]; default: o = 0; endcase
endmodule
