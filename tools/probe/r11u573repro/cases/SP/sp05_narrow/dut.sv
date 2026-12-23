// § pkgStructCallRefFolds573 grid SP/sp05: a struct of 64 bits or fewer built
// by a call.
package p;
  typedef struct packed {
    logic [15:0] a;
    logic [15:0] b;
  } cfg_t;
  function automatic cfg_t mk(int unsigned x);
    mk = '{a: x, b: 16'd9};
  endfunction
  localparam cfg_t DC = mk(5);
endpackage
module child #(parameter p::cfg_t C = p::DC) (output logic [C.a-1:0] o);
  assign o = '0;
endmodule
module dut (output logic [4:0] o);
  child u (.o(o));
endmodule
