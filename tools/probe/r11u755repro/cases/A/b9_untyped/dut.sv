module child #(parameter  P = '0) (output logic o);
  assign o = P;
endmodule
module mid #(parameter  Q = '0) (output logic o);
  child #(.P(Q)) u_c (.o(o));
endmodule
module top (output logic o);
  mid u_m (.o(o));
endmodule
