program p #(parameter W = 2) (input logic [W-1:0] a, output logic [W:0] o);
endprogram
module top;
  logic [1:0] a1; logic [2:0] o1; logic [3:0] a2; logic [4:0] o2;
  p #(2) u1 (.a(a1), .o(o1));
  p #(4) u2 (.a(a2), .o(o2));
endmodule
