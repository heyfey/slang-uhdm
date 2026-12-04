// § pkgStructCallRefFolds573 grid SP/sp07: the function builds the struct in
// a local by member writes (ff_nested_cfg_guard's shape).
package p;
  typedef struct packed {
    logic [31:0] a;
    logic [31:0] b;
    logic [31:0] c;
    logic [31:0] d;
    logic [1:0]  e;
  } cfg_t;
  function automatic cfg_t mk(int unsigned x);
    cfg_t r;
    r.a = x;
    r.b = 32'd9;
    r.c = 32'd7;
    r.d = 32'd14;
    r.e = 2'b10;
    return r;
  endfunction
  localparam cfg_t DC = mk(5);
endpackage
module child #(parameter p::cfg_t C = p::DC) (output logic [C.a-1:0] o);
  assign o = '0;
endmodule
module dut (output logic [4:0] o);
  child u (.o(o));
endmodule
