// pass 573 verifier grid b01_nested: a nested struct member
package p;
  typedef struct packed { logic [31:0] lo; logic [31:0] hi; } pair_t;
  typedef struct packed {
    pair_t q;
    logic [31:0] c;
    logic [31:0] d;
    logic [1:0]  e;
  } cfg_t;
  function automatic cfg_t mk(int unsigned x, int unsigned y);
    mk = '{q: '{lo: x, hi: y}, c: 32'd7, d: x + y, e: 2'b10};
  endfunction
  localparam cfg_t DC = mk(5, 9);
endpackage
module child #(parameter p::cfg_t C = p::DC) (output logic [C.q.lo-1:0] o);
  assign o = '0;
endmodule
module dut (output logic [4:0] o);
  child u (.o(o));
endmodule
