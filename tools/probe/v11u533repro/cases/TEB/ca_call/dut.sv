module top(output int o1, o2);
  function automatic int f(input int v); return (v > 3) ? 7 : 3; endfunction
  localparam N = 2;
  assign o1 = f(N);
  assign o2 = f(9);
endmodule
