module child #(parameter int W = 4, parameter bit P = '0, parameter bit R = 1'b1) (output logic o);
  assign o = P;
endmodule
module mid #(parameter bit Q = '0) (output logic o);
  child #(.W(8), .P(Q)) u_c (.o(o));
endmodule
module top (output logic o);
  mid u_m (.o(o));
endmodule
