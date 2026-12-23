module child #(parameter bit P = 1'b1) (output logic o);
  assign o = P;
endmodule
module mid #(parameter bit Q = '0) (output logic o);
  localparam bit L = Q;
  child #(.P(L)) u_c (.o(o));
endmodule
module top (output logic o);
  mid u_m (.o(o));
endmodule
