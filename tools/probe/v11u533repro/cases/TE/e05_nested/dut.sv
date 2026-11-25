module top();
  function automatic int f1(input int v); return (v > 3) ? ((v > 6) ? 3 : 2) : 1; endfunction
  function automatic int f2(input int v); return (v > 3) ? 3 : (v > 1) ? 2 : $clog2(v); endfunction
  function automatic int f3(input int v); return (v > 3) ? $clog2(v) : ((v == 1) ? 0 : $clog2(v)); endfunction
  localparam A = f1(8), B = f1(5), C = f1(1), D = f2(5), E = f2(2), F = f2(1), G = f3(8), H = f3(1), I = f3(2);
endmodule
