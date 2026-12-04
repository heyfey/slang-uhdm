// pass 573 verifier grid b12_body_localparam: a body localparam of the child reading the package parameter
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
module child (output logic [4:0] o);
  localparam p::cfg_t C = p::DC;
  logic [C.b-1:0] w;
  assign w = '0;
  assign o = '0;
endmodule
module dut (output logic [4:0] o);
  child u (.o(o));
endmodule
