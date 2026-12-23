module top (output logic [31:0] o);
  always_comb o = $bits(struct packed { logic [6:0] a; logic b; });
endmodule
