module M #(parameter W = 1) (input logic [W-1:0] a, output logic [W-1:0] b);
endmodule
module top;
  logic [5:0] a;
  logic [5:0] b;
  M #(.W(3)) m [1:0] (.a, .b);
endmodule
