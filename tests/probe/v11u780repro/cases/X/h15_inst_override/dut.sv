module sub #(parameter int Q = 1) (output logic [31:0] o);
  assign o = Q;
endmodule
module top #(parameter int P = 5) (output logic [31:0] o);
  if (1) begin : gq
    sub #(.Q(P ^ 3)) s (.o(o));
  end
endmodule
