module sub;
  parameter real P = 2.0;
  localparam U = P;
  localparam real R = P;
  localparam [63:0] W = P;
endmodule
module top;
  sub #(.P(3.5)) a();
  sub b();
endmodule
