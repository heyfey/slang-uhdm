package p;
  typedef struct packed { bit u; int unsigned w; } o_t;
  localparam o_t Min = '{u: 1'b0, w: 3};
  function automatic int unsigned f(int unsigned a, o_t o);
    f = a + o.w;
  endfunction
endpackage
module dut (output logic [7:0] o);
  localparam p::o_t LMin = '{u: 1'b1, w: 5};
  localparam int unsigned R = p::f(2, LMin);
  localparam int unsigned R2 = p::f(2, p::Min);
  assign o = 8'(R + R2);
endmodule
