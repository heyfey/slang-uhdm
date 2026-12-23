module dut (output int o);
  typedef int row_t [2][2];
  typedef row_t tab_t;
  tab_t t;
  assign t = '{'{1, 2}, '{3, 4}};
  assign o = t[1][1];
endmodule
