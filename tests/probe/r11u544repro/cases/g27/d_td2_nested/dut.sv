module dut #(parameter int unsigned W = 4, parameter int unsigned R = 2) (output int unsigned o0, o1);
  typedef int unsigned perm_t [R][W];
  perm_t Perm;
  assign Perm = '{'{1, 2, 2, 1}, '{0, 3, 3, 0}};
  assign o0 = Perm[0][1];
  assign o1 = Perm[1][1];
endmodule
