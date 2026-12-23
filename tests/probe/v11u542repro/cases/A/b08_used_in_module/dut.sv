package p;
  typedef struct packed { bit u; int unsigned w; } o_t;
  localparam o_t Min = '{u: 1'b0, w: 3};
  function automatic int unsigned f(int unsigned a, o_t o);
    f = a + o.w;
  endfunction
  localparam int unsigned R = f(2, Min);
endpackage
module dut (output logic [7:0] o);
  assign o = 8'(p::R);
endmodule
