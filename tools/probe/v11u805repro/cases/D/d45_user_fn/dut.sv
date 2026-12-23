module sub #(parameter real G = 3.25) (output longint o);
  function automatic real dbl(real x); return x * 2.0; endfunction
  localparam int K = int'(dbl(G));
  assign o = K;
endmodule
module dut(output longint a, b);
  sub u0(a);
  sub #(.G(3.4)) u1(b);
endmodule
