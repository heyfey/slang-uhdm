module leaf #(parameter int P[2] = '{0, 3}) (output logic [31:0] y);
  assign y = P[0] + P[1];
endmodule
module top(output logic [31:0] v);
  leaf #(.P('{11, 12})) o (.y(v));
endmodule
