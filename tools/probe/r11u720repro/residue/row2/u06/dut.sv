module dut (output logic [3:0] p);
  typedef int unsigned tab_t [3];
  localparam tab_t T [2] = '{'{1, 2, 3}, '{4, 5, 6}};
  assign p = 4'(T[1][1]);
endmodule
