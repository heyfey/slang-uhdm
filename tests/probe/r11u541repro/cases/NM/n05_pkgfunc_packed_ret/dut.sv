// rank 15 face A, FuncStruct verbatim shape: packed-array-of-typedef return, element write.
package p;
  typedef logic [31:0] w_t;
  function automatic w_t [1:0] f(input w_t a);
    automatic w_t s;
    s = 32'h11111111;
    f[0] = s;
    f[1] = a;
  endfunction
endpackage
module dut import p::*; (input logic [31:0] a, output logic [63:0] o);
  assign o = f(a);
endmodule
