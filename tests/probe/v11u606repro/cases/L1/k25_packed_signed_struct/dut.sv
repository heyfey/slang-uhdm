package p;
  typedef struct packed signed { int a; int b; } cfg_t;
  function automatic cfg_t f(int x, int y);
    f = '{a: x, b: y};
  endfunction
endpackage
module dut(output logic [63:0] o);
  localparam p::cfg_t C = p::f(-5, 32);
  assign o = 0;
endmodule
