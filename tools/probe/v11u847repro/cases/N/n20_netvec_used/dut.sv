package pk;
  typedef logic [3:0] t_t;
endpackage
module top (output logic [3:0] q);
  wire pk::t_t dv;
  assign dv = 4'h1;
  assign q = dv;
endmodule
