module sub;
  parameter real P = 2.0;
  localparam U = P;
  localparam real R = P;
  localparam [63:0] W = P;
endmodule
module top;
  sub a();
  defparam a.P = 4.0;
endmodule
