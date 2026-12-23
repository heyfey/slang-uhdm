module c #(parameter B = 1+1);
  logic [7:0] o;
  assign o = B + 1;
endmodule
module top;
  if (1) begin : g
    c #(.B('d3)) u1();
  end
endmodule
