module child #(parameter bit P = 1'b1) (output logic o);
  assign o = P;
endmodule
module mid #(parameter bit Q = '0, parameter bit R = '0, parameter int S = 1) (output logic o);
  child #(.P(S ? Q : R)) u_c (.o(o));
endmodule
module top (output logic o);
  mid u_m (.o(o));
endmodule
