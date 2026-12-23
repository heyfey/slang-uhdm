module top();
  function automatic int g(input int v); return v + 1; endfunction
  function automatic int f(input int v); return (v > 3) ? g(v) : g(0); endfunction
  localparam A = f(1);
endmodule
