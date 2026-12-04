// § pkgStructCallRefFolds573 grid SP/sp06 (control): the package struct
// parameter is an assignment pattern, not a call.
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
  child u (.o(o));
endmodule
