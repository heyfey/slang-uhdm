module dut (output logic [3:0] p);
  typedef int unsigned tab_t [3];
  localparam int unsigned T [3] = '{1, 2, 3};
  assign p = 4'(T[1]);
endmodule
