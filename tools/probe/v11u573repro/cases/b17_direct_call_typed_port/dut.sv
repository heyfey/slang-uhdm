// pass 573 verifier grid b17_direct_call_typed_port: a port parameter defaulted to a direct call, overridden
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
module child #(parameter p::cfg_t C = p::mk(5, 9)) (output logic [C.a-1:0] o);
  assign o = '0;
endmodule
module dut (output logic [4:0] o, output logic [2:0] o2);
  localparam p::cfg_t L = p::mk(3, 4);
  child u (.o(o));
  child #(.C(L)) v (.o(o2));
endmodule
