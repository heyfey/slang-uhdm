module top();
  function automatic int f1(input int v); int t; t = 5; return (v > 3) ? t : 1; endfunction
  function automatic logic [7:0] f2(input int v); logic [3:0] t; t = 4'd9; return (v > 3) ? t : 8'd1; endfunction
  function automatic int g(input int v); return v * 2; endfunction
  function automatic int f3(input int v); int t; t = g(v); return (v > 3) ? t : g(1); endfunction
  function automatic int f4(input int v); logic [3:0] t; t = 4'd3; f4 = (v > t) ? 1 : 2; endfunction
  localparam A = f1(5), B = f1(1), C = f2(5), D = f2(1), E = f3(5), F = f3(1), G = f4(5), H = f4(1);
endmodule
