package p;
  parameter W = 8;
  parameter A = W + 1;
  parameter B = A;
endpackage
module top;
  parameter W = 8;
  parameter A = W + 1;
  for (genvar g = 0; g < 3; g++) begin : gl
    localparam B = A;
    localparam C = W << 1;
    localparam D = C;
  end
  if (1) begin : gi
    localparam E = A;
  end
  localparam F = p::B;
endmodule
