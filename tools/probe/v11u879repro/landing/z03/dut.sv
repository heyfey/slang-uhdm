// landing 879 z03: calls with constant arguments: system functions and a constant function
module dut (input [7:0] a, output [7:0] y, output [31:0] z, output [3:0] c);
  parameter W = 12;
  typedef logic [W-1:0] w_t;
  function automatic integer f(input integer x);
    f = x * 2 + 1;
  endfunction
  localparam C = $clog2(W);
  localparam B = $bits(w_t);
  localparam F = f(W);
  localparam S = $signed(4'hF);
  wire [$clog2(W)-1:0] idx;
  reg [f(2)-1:0] r;
  assign y = a + $bits(a);
  assign z = f(W) + $clog2(W + 4);
  assign c = $countones(8'h5A);
  assign idx = $unsigned(-1);
endmodule
