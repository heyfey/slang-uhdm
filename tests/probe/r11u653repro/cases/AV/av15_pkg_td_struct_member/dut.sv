package p;
  typedef struct packed { enum logic [7:0] { A = 8'h3c, B = 8'h01 } f; } s_t;
endpackage
module top(output logic [7:0] w);
  p::s_t s;
  assign w = s;
endmodule
