module child #(parameter bit P = 1'b1) (output logic o);
  assign o = P;
endmodule
module mid (output logic o);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam bit L = '0;
    child #(.P(L)) u_c ();
  end
  assign o = 1'b0;
endmodule
module top (output logic o);
  mid u_m (.o(o));
endmodule
