package a;
  function automatic int f(int v); return v + b::K; endfunction
endpackage
package b;
  localparam int K = 5;
endpackage
module top(output int o);
  assign o = a::f(1);
endmodule
