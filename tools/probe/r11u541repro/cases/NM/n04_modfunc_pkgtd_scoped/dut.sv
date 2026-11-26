// rank 15 face A: a module function's local of a SCOPED package typedef.
package p;
  typedef logic [31:0] w_t;
endpackage
module dut (input logic [31:0] a, output logic [31:0] o);
  function automatic p::w_t f(input p::w_t a);
    automatic p::w_t s;
    s = 32'h11111111;
    f = s ^ a;
  endfunction
  assign o = f(a);
endmodule
