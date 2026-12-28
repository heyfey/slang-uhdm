package pk;
  typedef logic t_t;
endpackage

module top (input logic d, output logic q);
  localparam pk::t_t P = 1'b1;
  assign q = d & P;
endmodule
