package p;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  function automatic cfg_t f(int unsigned x, int unsigned y);
    f = '{a: x, b: y};
  endfunction
endpackage
module dut #(parameter p::cfg_t C = p::f(5, 32)) (output logic [31:0] o);
  assign o = 0;
endmodule
