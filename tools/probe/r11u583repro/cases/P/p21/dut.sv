package p;
  typedef struct packed { int a; int b; } cfg_t;
  function automatic cfg_t mk(); mk = '{a: 1, b: 2}; endfunction
  localparam cfg_t D = mk();
  localparam cfg_t C = '{a: D.a, b: 3};
endpackage
module top (output int o);
  assign o = p::C.b;
endmodule
