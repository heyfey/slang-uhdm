// landing 879 z04: what stays an expression: shifts, powers and patterns with a signal operand, beside constant ones
module dut (input [7:0] a, input [2:0] s, output [7:0] y, output [7:0] z, output [15:0] p, output [7:0] q);
  parameter P = 2;
  typedef struct packed { logic [3:0] x; logic [3:0] y; } p_t;
  p_t v;
  assign y = a << P;
  assign z = 8'd1 << s;
  assign p = a ** P;
  assign q = (P ** 3) >> s;
  assign v = '{x: a[3:0], y: 4'd3};
  wire [7:0] k = (8'd200 >>> 1) + (a >>> P);
  wire [7:0] m = -8'sd4 / 2;
endmodule
