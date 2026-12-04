module top(input logic [3:0] a, input logic [3:0] b, input logic [3:0] c,
           output logic d, output logic e, output logic [3:0] f);
  let op(x, y, z) = |((x | y) & z);
  let twice(v) = v + v;
  assign d = op(.x(a), .y(b), .z(c));
  assign e = op(c, b, a);
  assign f = twice(a);
endmodule
