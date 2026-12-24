module sub #(parameter int P = 'sb1) ();
endmodule
module top;
  sub #(.P('b1)) u();
endmodule
