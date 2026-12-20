module child #(parameter bit P = 1'b1) (output logic o);
  assign o = P;
endmodule
module mid #(parameter bit Q = '0) (output logic o);
  for (genvar i = 0; i < 3; i++) begin : g
    child #(.P(Q)) u_c ();
  end
  assign o = 1'b0;
endmodule
module top (output logic o);
  mid u_m (.o(o));
endmodule
