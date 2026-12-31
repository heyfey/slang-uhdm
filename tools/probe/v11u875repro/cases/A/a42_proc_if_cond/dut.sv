module top(input [10:0] v, input w, output logic [3:0] o);
  parameter [3:0] P = 8;
  always_comb if (P == 8) o = v[3:0]; else o = 0;
endmodule
