module top(output int o);
  function automatic int f(); int a, b, n; n = 0; for ({a, b} = 0; n < 2; n++) n = n; return n; endfunction
  localparam int P = f();
  assign o = P;
endmodule
