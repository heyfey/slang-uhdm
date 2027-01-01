// landing 881 z02: wide and long values, a value with x and z digits, a parameter without parentheses
module sub #(parameter W = 4, parameter [63:0] V = 64'd1) (output [W-1:0] y);
  assign y = V[W-1:0];
endmodule
module dut (output [3:0] y0, output [7:0] y1, output [71:0] w, output [7:0] x);
  parameter [71:0] P_WIDE = 72'h12_3456_789a_bcde_f012;
  parameter [63:0] P_LONG = 64'hFFFF_FFFF_FFFF_FFFF;
  parameter [7:0]  P_X    = 8'b1x0z_10xz;
  parameter        P_BIG  = 4294967295;
  sub u0 (.y(y0));
  sub #(8, 64'hA5) u1 (.y(y1));
  assign w = P_WIDE ^ {8'd0, P_LONG};
  assign x = P_X;
  wire [31:0] t = P_BIG;
endmodule
