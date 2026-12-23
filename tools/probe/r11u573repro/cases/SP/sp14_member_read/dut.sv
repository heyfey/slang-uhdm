// § pkgStructCallRefFolds573 grid SP/sp14: sp01 with a continuous assignment
// reading a member of the folded struct parameter.
package p;
  typedef struct packed {
    logic [31:0] a;
    logic [31:0] b;
    logic [31:0] c;
    logic [31:0] d;
    logic [1:0]  e;
  } cfg_t;
  function automatic cfg_t mk(int unsigned x, int unsigned y);
    mk = '{a: x, b: y, c: 32'd7, d: x + y, e: 2'b10};
  endfunction
  localparam cfg_t DC = mk(5, 9);
endpackage

module child #(parameter p::cfg_t C = p::DC) (output logic [C.a-1:0] o, output logic [31:0] w);
  assign o = '0;
  assign w = C.b;
endmodule
module dut (output logic [4:0] o);
  logic [31:0] w;
  child u (.o(o), .w(w));
endmodule
