module top();
  parameter real A = 1.176;
  parameter real B = 0.5;
  parameter t = (A > B) ? A : B;
endmodule
