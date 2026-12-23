module top(output int o);
  localparam int A = 2;
  function automatic int g(int x); return x + 1; endfunction
  assign o = g(A) ^ g(3);
endmodule
