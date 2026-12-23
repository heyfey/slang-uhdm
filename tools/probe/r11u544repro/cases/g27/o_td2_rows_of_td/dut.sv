module dut (output int unsigned o0, o1);
  typedef int unsigned row_t [4];
  typedef row_t tab_t [2];
  tab_t T;
  assign T = '{'{1, 2, 2, 1}, '{0, 3, 3, 0}};
  assign o0 = T[0][1];
  assign o1 = T[1][1];
endmodule
