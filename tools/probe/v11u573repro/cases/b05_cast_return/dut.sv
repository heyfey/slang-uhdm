// pass 573 verifier grid b05_cast_return: the function returns a cast pattern
package p;
  typedef struct packed {
    logic [31:0] a;
    logic [31:0] b;
    logic [31:0] c;
    logic [31:0] d;
    logic [1:0]  e;
  } cfg_t;
  function automatic cfg_t mk(int unsigned x, int unsigned y);
    return cfg_t'('{a: x, b: y, c: 32'd7, d: x + y, e: 2'b10});
  endfunction
  localparam cfg_t DC = mk(5, 9);
endpackage
module child #(parameter p::cfg_t C = p::DC) (output logic [C.a-1:0] o);
  assign o = '0;
endmodule
module dut (output logic [4:0] o);
  child u (.o(o));
endmodule
