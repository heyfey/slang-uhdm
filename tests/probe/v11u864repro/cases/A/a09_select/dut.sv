module M(input logic a, output logic b);
endmodule
module top;
  logic [3:0] a;
  logic [1:0] b;
  M m [1:0] (.a(a[1:0]), .b);
endmodule
