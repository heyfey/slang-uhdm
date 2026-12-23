package p;
  typedef struct packed { bit u; int unsigned w; } o_t;
  function automatic o_t mk(int unsigned x);
    mk = '{u: 1'b1, w: x};
  endfunction
  localparam o_t Min = mk(4);
  function automatic int unsigned f(int unsigned a, o_t o);
    f = a + o.w;
  endfunction
  localparam int unsigned R = f(2, Min);
endpackage
module dut (output logic [7:0] o);
  assign o = 8'd0;
endmodule
