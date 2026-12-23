// a chain that ends in a function-built constant (the law abstains)
package p;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  function automatic cfg_t mk(int unsigned x);
    cfg_t r; r.a = x; r.b = x + 1; return r;
  endfunction
endpackage
module leaf import p::*; #(parameter cfg_t C = '0) (output logic [31:0] o);
  assign o = C.b;
endmodule
module mid import p::*; #(parameter cfg_t C = '0) (output logic [31:0] o);
  leaf #(.C(C)) u (.o(o));
endmodule
module dut import p::*; (output logic [31:0] o);
  localparam cfg_t L = mk(5);
  mid #(.C(L)) m (.o(o));
endmodule
