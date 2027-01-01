package pk;
  parameter real P = 2.0;
  localparam U = P;
  localparam real R = P;
  localparam [63:0] W = P;
endpackage
module top;
  localparam real X = pk::R;
endmodule
