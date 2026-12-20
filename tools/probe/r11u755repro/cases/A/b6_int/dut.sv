module child #(parameter int P = '0) (output logic o);
  assign o = P;
endmodule
module mid #(parameter int Q = '0) (output logic o);
  child #(.P(Q)) u_c (.o(o));
endmodule
module top (output logic o);
  mid u_m (.o(o));
endmodule
