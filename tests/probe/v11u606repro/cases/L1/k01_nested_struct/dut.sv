package p;
  typedef struct packed { logic [3:0] c; logic [3:0] d; } in_t;
  typedef struct packed { in_t i; int unsigned b; } cfg_t;
  function automatic cfg_t f(int unsigned x, int unsigned y);
    f = '{i: '{c: x[3:0], d: 4'h1}, b: y};
  endfunction
endpackage
module dut(output logic [31:0] o);
  localparam p::cfg_t C = p::f(5, 32);
  assign o = 0;
endmodule
