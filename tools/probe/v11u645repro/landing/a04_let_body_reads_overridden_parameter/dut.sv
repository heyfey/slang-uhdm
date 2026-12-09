module leaf #(parameter int P = 3) (output logic [3:0] o);
  let A = P;
  assign o = A;
endmodule
module top(output logic [3:0] o, output logic [3:0] q);
  leaf #(.P(5)) u0 (.o(o));
  leaf #(.P(6)) u1 (.o(q));
endmodule
