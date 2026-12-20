module child #(parameter bit P = '1) (output logic o);
  assign o = P;
endmodule
module mid #(parameter bit Q = '0) (output logic [1:0] o);
  child #(.P(Q)) u_c0 (.o(o[0]));
  child #(.P(Q)) u_c1 (.o(o[1]));
endmodule
module top (output logic [1:0] o);
  mid u_m (.o(o));
  mid u_m2 (.o());
endmodule
