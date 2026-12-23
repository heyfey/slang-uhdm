package pk;
  typedef enum logic [2:0] {A, B} base_t;
  typedef base_t alias_t;
endpackage
module dut(input logic [$bits(pk::alias_t)-1:0] d, output logic o);
  assign o = ^d;
endmodule
