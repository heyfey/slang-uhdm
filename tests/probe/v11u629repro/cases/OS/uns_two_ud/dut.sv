module c #(parameter unsigned B = 1);
  logic [7:0] o;
  assign o = B;
endmodule
module top;
  c #(.B('d3)) u1();
  c #(.B('d5)) u2();
endmodule
