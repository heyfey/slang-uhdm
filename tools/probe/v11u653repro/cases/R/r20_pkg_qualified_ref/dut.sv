package pk;
  enum logic [1:0] {PA, PB = 2'd2} [1:0] pv;
endpackage
module top(output logic [1:0] o);
  assign o = pk::PB;
endmodule
