// landing 882 z04: actuals of a module no file defines inside generate blocks and instance arrays, beside a defined one
module def (input [3:0] i, output o);
  assign o = ^i;
endmodule
module dut (input [15:0] d, output [3:0] q, output [3:0] r);
  parameter N = 4;
  genvar g;
  generate
    for (g = 0; g < N; g = g + 1) begin : gl
      nodef4 u (.i(d[g*4 +: 4]), .k(g), .o(q[g]));
      def    v (.i(d[g*4 +: 4]), .o(r[g]));
    end
    if (N > 2) begin : gi
      nodef4 w (.i(d[N-1:0]), .k(N), .o());
    end
  endgenerate
  nodef4 arr [1:0] (.i(d[7:0]), .k(N + 1), .o());
endmodule
