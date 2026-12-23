module top #(parameter int P = $bits(struct packed { logic [3:0] a; logic b; })) (output logic [31:0] o);
  assign o = P;
endmodule
