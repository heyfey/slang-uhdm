package pk;
  typedef logic [7:0] t_t;
endpackage
module c import pk::*; (output logic o);
  parameter t_t R = 8'h5a;
  parameter t_t P = R;
  assign o = 1'b0;
endmodule
module top(output logic o);
  c u(.o(o));
endmodule
