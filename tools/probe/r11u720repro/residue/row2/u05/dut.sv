package pk;
  typedef int unsigned tab_t [3];
endpackage
module dut (output logic [3:0] p);
  localparam pk::tab_t T = '{1, 2, 3};
  assign p = 4'(T[1]);
endmodule
