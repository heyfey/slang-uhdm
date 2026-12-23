package p;
  typedef logic [3:0] t_t;
endpackage
module top import p::*; (input logic clk, input logic s, output logic [3:0] o);
  function automatic t_t f(input logic a);
    f = {4{a}};
  endfunction
  always_ff @(posedge clk) o <= f(s);
endmodule
