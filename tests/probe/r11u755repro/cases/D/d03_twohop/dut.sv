module child #(parameter bit P = '1) (output logic o);
  assign o = P;
endmodule
module mid2 #(parameter bit R = '1) (output logic o);
  child #(.P(R)) u_c (.o(o));
endmodule
module mid #(parameter bit Q = '0) (output logic o);
  mid2 #(.R(Q)) u_m2 (.o(o));
endmodule
module top (output logic o);
  mid u_m (.o(o));
endmodule
