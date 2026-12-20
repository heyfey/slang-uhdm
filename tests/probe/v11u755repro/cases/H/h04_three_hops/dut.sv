module child #(parameter bit P = 1'b1) (output logic o);
  assign o = P;
endmodule
module m2 #(parameter bit R = '0) (output logic o);
  child #(.P(R)) u_c (.o(o));
endmodule
module m1 #(parameter bit Q = '0) (output logic o);
  m2 #(.R(Q)) u_2 (.o(o));
endmodule
module mid #(parameter bit S = '0) (output logic o);
  m1 #(.Q(S)) u_1 (.o(o));
endmodule
module top (output logic o);
  mid u_m (.o(o));
endmodule
