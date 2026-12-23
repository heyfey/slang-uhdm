module child #(parameter bit P = '1) (output logic o);
  assign o = P;
endmodule
module mid (output logic o);
  localparam bit L = '0;
  child #(.P(L)) u_c (.o(o));
endmodule
module top (output logic o);
  mid u_m (.o(o));
endmodule
