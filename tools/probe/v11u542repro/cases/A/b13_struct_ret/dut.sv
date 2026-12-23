package p;
  typedef struct packed { bit u; int unsigned w; } o_t;
  localparam o_t Min = '{u: 1'b0, w: 3};
  function automatic o_t f(int unsigned a, o_t o);
    f = '{u: o.u, w: a + o.w};
  endfunction
  localparam o_t Cfg = f(2, Min);
  localparam int unsigned W = Cfg.w;
endpackage
module dut (output logic [7:0] o);
  assign o = 8'd0;
endmodule
