// landing 875 z04: a parameter as the actual of an instance of a module no file defines, in a generate loop
module top (input [3:0] d, output [1:0] q);
  parameter [3:0] P = 4'd10;
  parameter [1:0] S = 2'd1;
  genvar g;
  generate
    for (g = 0; g < 2; g = g + 1) begin : blk
      nodef u (.a(P), .s(S[0]), .d(d[g]), .q(q[g]));
    end
  endgenerate
endmodule
