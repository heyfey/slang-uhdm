// landing 887 z02: overridden parameters of child instances read in range bounds and in port actuals
module leaf #(parameter s = 2, parameter l = 1, parameter integer k = 4) (input [s-1:l] d, output [k-1:0] q);
  wire [s+k:l] t = {d, d};
  assign q = t[k-1:0];
endmodule
module dut #(parameter N = 6) (input [7:0] a, output [3:0] q0, output [7:0] q1, output [2:0] q2);
  leaf u0 (.d(a[1:1]), .q(q0));
  leaf #(4, 0, 8) u1 (.d(a[3:0]), .q(q1));
  leaf #(.s(N), .l(N - 4), .k(3)) u2 (.d(a[N-1:N-4]), .q(q2));
endmodule
