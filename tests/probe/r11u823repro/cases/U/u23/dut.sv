module sub #(parameter int P = 'b1) ();
endmodule
module top;
  sub u1();
  sub #(.P(2)) u2();
endmodule
