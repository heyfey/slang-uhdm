module top (output logic [31:0] o);
  logic [$bits(struct packed { logic [3:0] a; logic b; })-1:0] v;
  assign o = v;
endmodule
