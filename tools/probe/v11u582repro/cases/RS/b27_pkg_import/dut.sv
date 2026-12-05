package pk;
  localparam real P = 3.0;
endpackage
module top import pk::*; (output logic [31:0] q);
  assign q = P;
endmodule
