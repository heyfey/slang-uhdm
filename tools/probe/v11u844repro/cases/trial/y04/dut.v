module y04a(input [1:0] a, output b);
  logic [1:0] x;
  assign x = ~a;
  assign b = ^x;
endmodule
module y04(input i, output o);
  wire new;
  reg var;
  always @(i) var = i;
  y04a u0(.a({var, i}), .b(new));
  assign o = new;
endmodule
