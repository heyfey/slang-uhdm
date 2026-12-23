// pass 573 verifier grid b02_enum_member: an enum member
package p;
  typedef enum logic [1:0] { E0, E1, E2 } e_t;
  typedef struct packed {
    logic [31:0] a;
    logic [31:0] b;
    logic [31:0] c;
    logic [31:0] d;
    e_t          e;
  } cfg_t;
  function automatic cfg_t mk(int unsigned x, int unsigned y);
    mk = '{a: x, b: y, c: 32'd7, d: x + y, e: E2};
  endfunction
  localparam cfg_t DC = mk(5, 9);
endpackage
module child #(parameter p::cfg_t C = p::DC) (output logic [C.a-1:0] o);
  assign o = '0;
endmodule
module dut (output logic [4:0] o);
  child u (.o(o));
endmodule
