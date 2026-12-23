package p;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  function automatic cfg_t f(int unsigned x, int unsigned y);
    f = '{a: x, b: y};
  endfunction
endpackage
module child (input logic [63:0] i, output logic [31:0] o);
  assign o = i[31:0];
endmodule
module dut(output logic [31:0] o);
  child u(.i(p::f(5, 32)), .o(o));
endmodule
