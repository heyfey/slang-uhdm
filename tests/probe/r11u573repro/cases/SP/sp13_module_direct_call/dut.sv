// § pkgStructCallRefFolds573 grid SP/sp13 (the direct-call half): a module localparam initialised by a direct call of
// a package function that returns a pattern over its formals (130 bits).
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
endpackage
module dut (output logic [4:0] o);
  localparam p::cfg_t L = p::mk(5, 9);
  assign o = '0;
endmodule
