package pk;
  localparam int PN = 2;
  typedef logic [(PN << 1):0] t_t;
endpackage
module dut (output logic o);
  pk::t_t v;
  assign o = v[0];
endmodule
