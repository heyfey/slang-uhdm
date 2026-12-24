module mid #(parameter P = 3) (input b, output [15:0] o);
  if (P > 1) begin : gi
    assign o = {1'b1 << P, 1'b0};
  end
endmodule

module top(input b, output [15:0] o);
  mid #(.P(8)) m(b, o);
endmodule
