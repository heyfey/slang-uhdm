module M(input logic a, output logic b);
endmodule
module top;
  logic [1:0] a;
  logic [1:0] b;
  logic c;
  M m [1:0] (.a, .b);
  M s (.a(a[0]), .b(c));
endmodule
