`define M(N) begin int N; N = 1; end
package p;
  class c;
    extern function new();
  endclass
  function c::new();
    int a;
    `M(x)
    begin int d; d = 1; end
    `M(y)
  endfunction
  class e;
    extern function new();
  endclass
  function e::new();
    int f;
    `M(z)
  endfunction
endpackage
module top; endmodule
