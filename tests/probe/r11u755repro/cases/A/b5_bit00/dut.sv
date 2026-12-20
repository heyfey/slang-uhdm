module child #(parameter bit [0:0] P = '0) (output logic o);
  assign o = P;
endmodule
module mid #(parameter bit [0:0] Q = '0) (output logic o);
  child #(.P(Q)) u_c (.o(o));
endmodule
module top (output logic o);
  mid u_m (.o(o));
endmodule
