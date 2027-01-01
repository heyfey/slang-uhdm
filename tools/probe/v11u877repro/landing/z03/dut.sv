// landing 877 z03: unnamed generate blocks (a loop, a conditional, a nested one, a case) and a name through one
module top ();
  parameter P = 1;
  genvar i;
  wire w0;
  for (i = 0; i < 2; i = i + 1) begin
    wire a;
  end
  if (P) begin
    wire b;
    if (P == 1) begin
      wire c;
    end
  end
  for (i = 0; i < 1; i = i + 1) begin : named
    if (P) begin
      wire d;
    end
  end
  case (P)
    1: begin
      wire e;
    end
    default: begin
      wire f;
    end
  endcase
  assign w0 = genblk2.b;
endmodule
