module top(output logic o);
  typedef struct packed { logic [8:0] lo; logic [8:0] hi; } cfg_t;
  localparam cfg_t pa = '{lo: 9'h001, hi: 9'h003};
  localparam cfg_t pb = '{lo: 9'h002, hi: 9'h005};
  logic [pa.hi:0] a;
  logic [pb.hi:0] b;
  assign o = a[0] ^ b[0];
endmodule
