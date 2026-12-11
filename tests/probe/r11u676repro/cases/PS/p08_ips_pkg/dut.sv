package pk;
  localparam bit [8:23] W = 16'hA5C3;
endpackage
module top (output logic [3:0] o);
  assign o = pk::W[12 +: 4];
endmodule
