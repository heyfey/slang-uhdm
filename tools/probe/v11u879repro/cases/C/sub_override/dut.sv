module sub #(parameter real P = 2.0) (output logic [63:0] o);
  assign o = P * 1000;
endmodule
module top(output logic [63:0] o1, output logic [63:0] o2);
  sub a(.o(o1));
  sub #(.P(3.0)) b(.o(o2));
endmodule
