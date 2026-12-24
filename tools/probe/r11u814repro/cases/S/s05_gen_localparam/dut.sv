module mid #(parameter P = 3) (input b, output [15:0] o);
  if (P > 1) begin : gi
    localparam [15:0] L = {1'b1 << P, 1'b0};
    assign o = L;
  end
endmodule

module top(input b, output [15:0] o);
  mid #(.P(8)) m(b, o);
endmodule
