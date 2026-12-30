module M #(parameter W = 1) (input logic [W-1:0] a, output logic [W-1:0] b);
endmodule
module top;
  logic [3:0] a;
  logic [3:0] b;
  M #(2) m [1:0] (.a, .b);
endmodule
