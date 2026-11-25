module top #(parameter N = 4)();
  function automatic int f(input int v); return (v > 3) ? 7 : 3; endfunction
  localparam A = f(N);
  localparam B = f(A);
  localparam C = f(f(1));
endmodule
