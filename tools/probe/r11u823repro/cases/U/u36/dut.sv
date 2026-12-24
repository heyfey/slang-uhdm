module sub #(parameter int P = 5) ();
endmodule
module top;
  sub #(.P('b1)) u();
endmodule
