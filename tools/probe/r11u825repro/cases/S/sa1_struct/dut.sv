module top (output logic [31:0] o);
  initial o = $size(struct packed { logic [2:0] a; logic b; });
endmodule
