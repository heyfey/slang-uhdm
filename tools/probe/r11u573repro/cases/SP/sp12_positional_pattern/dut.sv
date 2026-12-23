// § pkgStructCallRefFolds573 grid SP/sp12: a positional pattern over the
// formals, read through a qualified name in a module that also imports the
// package.
package p;
  typedef struct packed {
    logic [31:0] a;
    logic [31:0] b;
    logic [31:0] c;
    logic [31:0] d;
    logic [1:0]  e;
  } cfg_t;
  function automatic cfg_t mk(int unsigned x, int unsigned y);
    mk = '{x, y, 32'd7, x + y, 2'b10};
  endfunction
  localparam cfg_t DC = mk(5, 9);
endpackage
module child import p::*; #(parameter cfg_t C = p::DC) (output logic [C.a-1:0] o);
  assign o = '0;
endmodule
module dut (output logic [4:0] o);
  child u (.o(o));
endmodule
