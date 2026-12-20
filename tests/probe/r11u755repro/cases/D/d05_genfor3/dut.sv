module child #(parameter bit P = '1) (output logic o);
  assign o = P;
endmodule
module mid #(parameter bit Q = '0) (output logic [2:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    child #(.P(Q)) u_c (.o(o[i]));
  end
endmodule
module top (output logic [2:0] o);
  mid u_m (.o(o));
endmodule
