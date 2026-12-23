module m #(parameter int a = 4) ();
  localparam int b = a + 1;
  typedef enum logic [b-1:0] { e0, e1 } e_t;
  e_t x;
endmodule
module top;
  m #(.a(8)) u0 ();
  m #(.a(16)) u1 ();
  m u2 ();
endmodule
