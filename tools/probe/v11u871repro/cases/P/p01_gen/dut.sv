module top;
  parameter W = 8;
  parameter Z = 1;
  parameter A = W + 1;
  parameter X = 8'h17;
  for (genvar g = 0; g < 3; g++) begin : gl
    localparam B = A;
    localparam C = Z ? X : 3;
    localparam D = Z ? W : 3;
    logic [A + 'd1 : 0] v;
  end
  if (Z) begin : gi
    localparam E = A;
    localparam F = Z ? X : 3;
    localparam G = Z ? W : 3;
  end
endmodule
