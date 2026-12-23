package p;
  typedef struct packed { bit u; int unsigned w; } o_t;
  typedef struct packed { bit v; o_t o; } c_t;
  localparam o_t Min = '{u: 1'b0, w: 3};
  function automatic c_t f(o_t o);
    f = '{v: 1'b1, o: o};
  endfunction
  localparam c_t R = f(Min);
endpackage
module dut (output logic [33:0] o);
  assign o = p::R;
endmodule
