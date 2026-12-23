module top(output logic o);
  typedef struct packed { logic [8:0] lo; logic [8:0] hi; } cfg_t;
  localparam cfg_t pt = '{lo: 9'h004, hi: 9'h007};
  case (1)
    1: begin : g
      logic [pt.hi:pt.lo] v;
    end
    default: ;
  endcase
  assign o = g.v[4];
endmodule
