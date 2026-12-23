module top(output int o);
  localparam int A = 2;
  function automatic int h(int x); return x + 1; endfunction
  assign o = h(A) ^ 1;
endmodule
