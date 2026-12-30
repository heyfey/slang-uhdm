module M(input logic [1:0] a, output logic [1:0] b);
endmodule
module top;
  logic [1:0] a;
  logic [1:0] b;
  M m [1:0] (.a, .b);
endmodule
