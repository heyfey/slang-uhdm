// § pkgStructCallRefFolds573 grid SP/sp10 (control): the package parameter is
// a pattern; a body localparam reads it and overrides the child.
package p;
  typedef struct packed {
    logic [31:0] a;
    logic [31:0] b;
    logic [31:0] c;
    logic [31:0] d;
    logic [1:0]  e;
  } cfg_t;
  localparam cfg_t DC = '{a: 5, b: 9, c: 32'd7, d: 14, e: 2'b10};
endpackage
module child #(parameter p::cfg_t C = p::DC) (output logic [C.a-1:0] o);
  assign o = '0;
endmodule
module dut (output logic [4:0] o);
  localparam p::cfg_t L = p::DC;
  child #(.C(L)) u (.o(o));
endmodule
