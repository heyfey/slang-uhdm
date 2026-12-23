package pk;
  parameter bit Z = '0;
endpackage
module child #(parameter bit P = 1'b1) (output logic o);
  assign o = P;
endmodule
module mid #(parameter bit Q = 1'b1) (output logic o);
  child #(.P(pk::Z)) u_c (.o(o));
endmodule
module top (output logic o);
  mid u_m (.o(o));
endmodule
