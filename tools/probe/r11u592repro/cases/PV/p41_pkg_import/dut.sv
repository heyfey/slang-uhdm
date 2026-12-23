package pk;
  localparam real R = 2.0;
endpackage
module top import pk::*; (output logic [31:0] q);
  localparam real S = R;
  assign q = 0;
endmodule
