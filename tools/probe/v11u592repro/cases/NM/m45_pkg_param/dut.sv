package pk;
  localparam real P = 300.0;
endpackage
module top (output logic [31:0] q);
  wire [7:0] n = pk::P;
  assign q = n;
endmodule
