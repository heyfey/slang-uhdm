module c #(parameter B = 1) (output [7:0] o);
  assign o = B;
endmodule
module pa (output [7:0] o);
  c #(.B(3)) u(.o(o));
endmodule
module pb (output [7:0] o);
  c #(.B(7)) u(.o(o));
endmodule
module top(output [7:0] o1, output [7:0] o2);
  pa a(.o(o1));
  pb b(.o(o2));
endmodule
