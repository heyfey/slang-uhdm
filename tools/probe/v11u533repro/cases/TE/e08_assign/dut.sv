module top();
  function automatic int f1(input int v); int r; r = (v > 3) ? 7 : 2; return r; endfunction
  function automatic int f2(input int v); f2 = (v > 3) ? 7 : 2; endfunction
  function automatic int f3(input int v); int r; r = (v > 3) ? $clog2(v) : 1; return r + 1; endfunction
  function automatic logic [3:0] f4(input int v); f4 = (v > 3) ? 1 : $clog2(v); endfunction
  localparam A = f1(5), B = f1(1), C = f2(5), D = f2(1), E = f3(8), F = f3(1), G = f4(1), H = f4(16);
endmodule
