module sub #(parameter int P = 5) ();
endmodule
module top;
  sub #(.P('b01)) u();
endmodule
