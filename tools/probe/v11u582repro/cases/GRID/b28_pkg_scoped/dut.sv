package pk;
  localparam real P = 3.0;
endpackage
module top (output logic [31:0] q);
  assign q = pk::P;
endmodule
