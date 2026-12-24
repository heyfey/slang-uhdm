module sub #(parameter int P = 'b1) ();
endmodule
module top;
  sub #(.P('sb1)) u();
endmodule
