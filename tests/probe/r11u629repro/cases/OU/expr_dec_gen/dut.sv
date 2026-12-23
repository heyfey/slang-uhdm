module c #(parameter A = 2, parameter B = A + 1) (output [7:0] o);
  if (1) begin : g
    logic q;
  end
  assign o = 8'(B);
endmodule
module top(output [7:0] o1, output [7:0] o2);
  c #(.B(2)) u1(.o(o1));
  assign o2 = 0;
endmodule
