package p;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  function automatic int unsigned f(int unsigned x, int unsigned y);
    cfg_t t;
    t = '{a: x, b: y};
    return t.a;
  endfunction
endpackage
module dut(output logic [31:0] o);
  localparam int unsigned C = p::f(5, 32);
  assign o = 0;
endmodule
