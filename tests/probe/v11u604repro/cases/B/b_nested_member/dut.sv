module top (output logic [31:0] o);
  localparam p = $bits(struct packed { struct packed { logic [3:0] a; logic b; } in; logic [2:0] c; });
  assign o = p;
endmodule
