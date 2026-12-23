package pk;
  typedef logic [47:0] base_t;
  typedef base_t alias_t;
endpackage
module dut(input logic [$bits(pk::alias_t)-1:0] d, output logic o);
  assign o = ^d;
endmodule
