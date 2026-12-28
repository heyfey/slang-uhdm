module sub #(parameter logic [7:0] P [4] = '{default: 0}) (output logic o);
  assign o = P[0][0];
endmodule

module top(output logic o);
  sub #(.P('{default: 1})) u0(.o(o));
endmodule
