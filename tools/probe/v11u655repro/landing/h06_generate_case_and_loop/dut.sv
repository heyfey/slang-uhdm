module top(output logic o);
  typedef struct packed { logic [8:0] lo; logic [8:0] hi; } cfg_t;
  localparam cfg_t pt = '{lo: 9'h004, hi: 9'h007};
  localparam int SEL = 1;
  case (SEL)
    0: begin : c0 logic [pt.hi:pt.lo] v; end
    default: begin : c1 logic [pt.hi:pt.lo] v; end
  endcase
  for (genvar i = 0; i < 2; i++) begin : g
    logic [pt.hi:pt.lo] v;
  end
  assign o = c1.v[4] ^ g[1].v[5];
endmodule
