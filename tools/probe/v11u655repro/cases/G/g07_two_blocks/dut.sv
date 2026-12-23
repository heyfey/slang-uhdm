module top(output logic o);
  typedef struct packed { logic [8:0] lo; logic [8:0] hi; } cfg_t;
  localparam cfg_t pt = '{lo: 9'h004, hi: 9'h007};
  if (1) begin : a
    logic [pt.hi:pt.lo] v;
  end
  if (1) begin : b
    logic [pt.hi:pt.lo] v;
  end
  assign o = a.v[4] ^ b.v[4];
endmodule
