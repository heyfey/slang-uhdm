module sub #(parameter [7:0] P = 5)(output logic [31:0] o);
  assign o = P;
endmodule
module top(output logic [31:0] o);
  sub #(.P(8'h11)) u(.o(o));
endmodule
