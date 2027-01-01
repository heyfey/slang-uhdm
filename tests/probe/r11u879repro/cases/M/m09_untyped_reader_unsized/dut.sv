// copied from the landing check of pass 871 (z02): an untyped parameter that is another parameter
module top ();
  parameter A = 8'h3c;
  parameter B = 16'd500;
  parameter C = 5;
  parameter D = 'h1f;
  parameter RA = A;
  parameter RB = B;
  parameter RC = C;
  parameter RD = D;
  localparam LA = RA;
endmodule
