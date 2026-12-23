module top();
  localparam P = 9;
  function automatic int f1(input int v); return (v > 3) ? $clog2(v) : 1; endfunction
  function automatic int f2(input int v); return (v > 3) ? $clog2(v) : P; endfunction
  function automatic int f3(input int v); return (v > 3) ? v : 1; endfunction
  function automatic int g(input int v); return v + 1; endfunction
  function automatic int f4(input int v); return (v > 3) ? g(v) : 5; endfunction
  function automatic int f5(input int v); return (v > 3) ? g(v) : $clog2(v); endfunction
  function automatic int f6(input int v); return (v > 3) ? 'h10 : 4'd3; endfunction
  function automatic int f7(input int v); return (v > 3) ? $bits(v) : 2; endfunction
  localparam A1 = f1(8), A2 = f1(2), B1 = f2(8), B2 = f2(2), C1 = f3(8), C2 = f3(2);
  localparam D1 = f4(8), D2 = f4(2), E1 = f5(8), E2 = f5(2), F1 = f6(8), F2 = f6(2);
  localparam G1 = f7(8), G2 = f7(2);
endmodule
