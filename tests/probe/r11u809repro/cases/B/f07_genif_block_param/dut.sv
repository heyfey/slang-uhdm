module m(input [3:0] i, output [3:0] o);
  assign o = i;
endmodule
module mid #(parameter P = 2) (input [7:0] e, output [3:0] o);
  if (P > 1) begin : g
    localparam R = 2;
    m u(1'b1 << R, o);
  end
endmodule
module top(input [7:0] e, output [3:0] o);
  mid #(.P(3)) r(e, o);
endmodule
