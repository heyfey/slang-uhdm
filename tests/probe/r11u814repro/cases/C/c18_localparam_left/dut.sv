module mid #(parameter P = 3) (input b, output [15:0] o);
  localparam [1:0] Q = 2'd1;
  assign o = {Q << P, 1'b0};
endmodule

module top(input b, output [15:0] o);
  mid #(.P(8)) m(b, o);
endmodule
