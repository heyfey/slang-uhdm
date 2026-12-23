module child #(parameter logic [3:0] P = 4'h5) (output logic o);
  assign o = P[0];
endmodule
module mid #(parameter bit Q = '0) (output logic o);
  child #(.P(Q)) u_c (.o(o));
endmodule
module top (output logic o);
  mid u_m (.o(o));
endmodule
