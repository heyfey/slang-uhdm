module c #(parameter unsigned B = 1);
  logic [7:0] o;
  assign o = B;
endmodule
module top;
  if (1) begin : g
    c #(.B('d3)) u();
  end
endmodule
