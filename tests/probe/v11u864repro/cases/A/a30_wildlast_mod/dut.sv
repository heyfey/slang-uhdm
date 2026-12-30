module M(input logic a, input logic c, output logic b);
endmodule
module top;
  logic [1:0] a;
  logic [1:0] b;
  logic [1:0] c;
  M m [1:0] (.c(c), .b, .*);
endmodule
