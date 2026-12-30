module mL_l10 (output logic [7:0] o);
  localparam C = 1;
  parameter P = 5;
  struct packed { logic [3:0] a; logic [3:0] b; } y;
  assign y = C ? P : 0;
  assign o = 8'd0;
endmodule
