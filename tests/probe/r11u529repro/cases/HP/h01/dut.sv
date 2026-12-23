module leaf #(parameter int P[2] = '{0, 3}) ();
endmodule
module top(output logic [31:0] v);
  leaf #(.P('{11, 12})) o ();
  assign v = o.P[0];
endmodule
