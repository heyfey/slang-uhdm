module sub #(parameter int D = '{4,4}) ();
endmodule

module top;
  sub #(.D(3)) u ();
endmodule
