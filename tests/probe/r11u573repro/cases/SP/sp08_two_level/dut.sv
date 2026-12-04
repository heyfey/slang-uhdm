// § pkgStructCallRefFolds573 grid SP/sp08: a top-level port parameter
// defaulted to the package parameter, relayed to a child by override.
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

module child #(parameter p::cfg_t C = p::DC) (output logic [C.a-1:0] o);
  assign o = '0;
endmodule
module dut #(parameter p::cfg_t C = p::DC) (output logic [4:0] o);
  child #(.C(C)) u (.o(o));
endmodule
