module mB_bs08 (output logic [7:0] o);
  parameter P = 3'b101;
  
  struct packed { logic [P:0] m; logic n; } q;
  assign o = 8'd0;
endmodule
