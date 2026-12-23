package p;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  function automatic cfg_t f(int unsigned x, int unsigned y);
    f = '{a: x, b: y};
  endfunction
endpackage
package q;
  localparam p::cfg_t PC = p::f(5, 32);
endpackage
module dut(output logic [63:0] o);
  assign o = q::PC;
endmodule
