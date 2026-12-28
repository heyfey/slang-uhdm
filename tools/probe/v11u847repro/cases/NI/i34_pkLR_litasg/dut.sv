package pk;
  typedef logic [3:0] t_t;
endpackage
module top;
  wire [3:0] c;
  wire pk::t_t dv = 4'h3;
  assign dv = c;
endmodule
