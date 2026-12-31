module sub(input .din(a[1:0]), output .dout(b));
  logic [3:0] a;
  logic b;
  assign b = ^a[3:2];
endmodule
module top(input logic [1:0] i, output logic o);
  sub u(.din(i), .dout(o));
endmodule
