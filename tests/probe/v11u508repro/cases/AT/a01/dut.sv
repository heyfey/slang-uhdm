package p;
  typedef int unsigned u_t;
  localparam u_t a = 6;
  localparam u_t b = a + 2;
  typedef enum logic [b-1:0] { e0, e1 } e_t;
endpackage
module top; endmodule
