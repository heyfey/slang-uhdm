// pass 573 verifier grid b19_w64: a 64-bit struct (the law abstains at 64 bits or fewer)
package p;
  typedef struct packed {
    logic [31:0] a;
    logic [31:0] b;
  } cfg_t;
  function automatic cfg_t mk(int unsigned x, int unsigned y);
    mk = '{a: x, b: y};
  endfunction
  localparam cfg_t DC = mk(5, 9);
endpackage
module child #(parameter p::cfg_t C = p::DC) (output logic [C.a-1:0] o);
  assign o = '0;
endmodule
module dut (output logic [4:0] o);
  child u (.o(o));
endmodule
