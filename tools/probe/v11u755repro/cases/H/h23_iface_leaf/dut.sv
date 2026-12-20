interface child #(parameter bit P = 1'b1);
  logic s;
  assign s = P;
endinterface
module mid #(parameter bit Q = '0) (output logic o);
  child #(.P(Q)) u_c ();
  assign o = u_c.s;
endmodule
module top (output logic o);
  mid u_m (.o(o));
endmodule
