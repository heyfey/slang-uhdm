package pk;
  parameter bit Z = '0;
endpackage
module child #(parameter bit P = '1) (output logic o);
  assign o = P;
endmodule
module top (output logic o);
  child #(.P(pk::Z)) u_c (.o(o));
endmodule
