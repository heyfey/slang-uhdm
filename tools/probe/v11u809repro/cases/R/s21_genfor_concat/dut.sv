module leaf #(parameter W = 4) (input [W-1:0] i, output [W-1:0] o);
  assign o = i;
endmodule
module mid #(parameter P = 2) (input [7:0] e, input b, input p, output [3:0] o);
  for (genvar g = 0; g < 3; g++) begin : gl
    leaf #(.W(4)) u({b, 3'd1 << g}, o);
  end
endmodule
module top(input [7:0] e, input b, input p, output [3:0] o);
  mid #(.P(3)) m(e, b, p, o);
endmodule
