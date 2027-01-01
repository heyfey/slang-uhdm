// landing 883 z02: parameters that are and are not overridden, and localparams that depend on them
module leaf #(parameter A = 1, parameter B = 2, parameter C = A + 1) (output [7:0] o);
  localparam LA = A - 1;
  localparam LB = B * 2;
  localparam LC = 7;
  assign o = LA + LB + LC + C;
endmodule
module dut (output [7:0] o0, output [7:0] o1, output [7:0] o2, output [7:0] o3);
  leaf              u0 (.o(o0));
  leaf #(5)         u1 (.o(o1));
  leaf #(.B(9))     u2 (.o(o2));
  leaf #(.A(3), .C(4)) u3 (.o(o3));
endmodule
