module child #(parameter bit P = '0) (output logic o);
  logic x;
  assign o = P & x;
endmodule
module mid #(parameter bit Q = '0) (output logic o);
  child #(.P(Q)) u_c (.o(o));
endmodule
module top (output logic o);
  mid u_m (.o(o));
endmodule
