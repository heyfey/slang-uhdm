module child #(parameter bit P = '1) (output logic o);
  assign o = P;
endmodule
module mid (output logic [1:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    localparam bit L = '0;
    child #(.P(L)) u_c (.o(o[i]));
  end
endmodule
module top (output logic [1:0] o);
  mid u_m (.o(o));
endmodule
