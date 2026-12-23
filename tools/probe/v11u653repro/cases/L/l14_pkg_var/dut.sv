package pk;
  enum logic [7:0] {P0 = 8'h3c, P1} pv;
endpackage
module top(output logic [7:0] o);
  assign o = pk::pv;
endmodule
