package pk;
  typedef int unsigned perm_t [2][3];
endpackage
module dut #(parameter int S = 1) (output int unsigned o);
  pk::perm_t p;
  assign p = '{'{S, S + 1, S + 2}, '{3, 4, 5}};
  assign o = p[1][2];
endmodule
