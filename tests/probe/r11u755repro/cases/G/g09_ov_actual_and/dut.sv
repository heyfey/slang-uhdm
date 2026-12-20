module leaf #(parameter bit P = 1'b1) (output logic o);
  assign o = P;
endmodule
module child #(parameter int A = 1) (output logic o);
  localparam bit W = A != 0;
  leaf #(.P(W && (A != 1))) u_l (.o(o));
endmodule
module top (output logic o);
  child u_c (.o(o));
endmodule
