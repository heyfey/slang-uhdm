`define FD function automatic int fx(int a); return a + 1; endfunction

module t (input int a, output int w, output int v);
  `FD
  function automatic int fb(int a); return a + 2; endfunction
  assign w = fx(a);
  assign v = fb(a);
endmodule
