module sub(input a, output [3:0] z);
  logic [3:0] v;
  assign v = {4{a}};
  assign z = v;
endmodule
module top(input a, output [3:0] z);
  sub u(.a(a), .z(z));
endmodule
