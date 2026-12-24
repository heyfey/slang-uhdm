module mid #(parameter P = 3) (input b, output [15:0] o [3]);
  for (genvar g = 0; g < 3; g++) begin : gg
    assign o[g] = {1'b1 << P, 1'b0};
  end
endmodule

module top(input b, output [15:0] o [3]);
  mid #(.P(8)) m(b, o);
endmodule
