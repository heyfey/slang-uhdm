module sub #(parameter W = 1) (input logic [W-1:0] a);
endmodule
module top(input logic [3:0] a);
  (* k = "v" *) sub #(.W(4)) u(.a(a));
endmodule
