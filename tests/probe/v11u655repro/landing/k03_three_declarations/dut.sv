module top(output logic o);
  typedef struct packed { logic [8:0] lo; logic [8:0] hi; } cfg_t;
  localparam cfg_t pt = '{lo: 9'h004, hi: 9'h007};
  logic [pt.hi:0] a;
  logic [pt.hi:0] b;
  logic [pt.hi:0] c;
  assign o = a[0] ^ b[0] ^ c[0];
endmodule
