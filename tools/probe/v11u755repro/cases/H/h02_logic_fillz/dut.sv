module child #(parameter bit P = 1'b1) (output logic o);
  assign o = P;
endmodule
module mid #(parameter logic Q = 'z) (output logic o);
  child #(.P(Q)) u_c (.o(o));
endmodule
module top (output logic o);
  mid u_m (.o(o));
endmodule
