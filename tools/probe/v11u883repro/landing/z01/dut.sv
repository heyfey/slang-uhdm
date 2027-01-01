// landing 883 z01: signed and unsigned typespecs of ports, nets, variables and parameters
module sub #(parameter signed [7:0] SP = -8'sd3, parameter [7:0] UP = 8'd3, parameter integer IP = 4, parameter int NP = 5)
  (input signed [7:0] a, input [7:0] b, output reg signed [8:0] s, output wire signed [15:0] m);
  wire signed [7:0] w = a;
  reg  signed [7:0] r;
  integer i;
  int unsigned u;
  byte by;
  localparam signed [3:0] LS = -4'sd2;
  localparam LU = SP + IP;
  always @* begin r = w + SP; s = r + b; i = IP; u = NP; by = LS; end
  assign m = a * $signed(b);
endmodule
module dut (input signed [7:0] x, input [7:0] y, output signed [8:0] s, output signed [15:0] m);
  sub #(.SP(-8'sd1)) u0 (.a(x), .b(y), .s(s), .m(m));
endmodule
