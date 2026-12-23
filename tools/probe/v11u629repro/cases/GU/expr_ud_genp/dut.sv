module c #(parameter A = 2, parameter B = A + 1) (output [7:0] o);
  assign o = 8'(B);
endmodule
module top(output [7:0] o1);
  if (1) begin : g
    c #(.B('d3)) u1(.o(o1));
  end
endmodule
