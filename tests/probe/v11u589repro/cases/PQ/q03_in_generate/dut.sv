program p (input logic [3:0] a);
endprogram
module top;
  logic [3:0] a;
  if (1) begin : g
    p u (.a(a));
  end
endmodule
