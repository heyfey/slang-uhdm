module top #(parameter N = 3)();
  localparam M = 7;
  function automatic int f(input int v); return (v >= 4) ? 3 : 2; endfunction
  function automatic int h(input int a, input int b); return (a > b) ? a - b : 1; endfunction
  localparam A = f(N), B = f(M), C = f(N + M), D = h(N, M), E = h(M, N);
  localparam logic [f(M):0] T = '1;
endmodule
