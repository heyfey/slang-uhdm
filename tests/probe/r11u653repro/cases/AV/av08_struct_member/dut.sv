module top(output logic [7:0] w);
  struct packed { enum logic [7:0] { A = 8'h3c, B = 8'h01 } f; } s;
  assign w = s;
endmodule
