// § pkgStructCallRefFolds573 grid SP/sp04 (control): the function writes a
// member of its own result (`mk.e = ...`); § pkgElabCallFoldWide526 keeps the
// call in the package.
package p;
  typedef struct packed {
    logic [31:0] a;
    logic [31:0] b;
    logic [31:0] c;
    logic [31:0] d;
    logic [1:0]  e;
  } cfg_t;
  function automatic cfg_t mk(int unsigned x);
    mk = '{a: x, b: 32'd9, c: 32'd7, d: 32'd14, e: 2'b00};
    mk.e = 2'b10;
  endfunction
  localparam cfg_t DC = mk(5);
endpackage
module child #(parameter p::cfg_t C = p::DC) (output logic [C.a-1:0] o);
  assign o = '0;
endmodule
module dut (output logic [4:0] o);
  child u (.o(o));
endmodule
