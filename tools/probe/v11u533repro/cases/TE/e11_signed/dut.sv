module top();
  function automatic int signed f1(input int v); return (v > 3) ? -5 : -1; endfunction
  function automatic int unsigned f2(input int v); return (v > 3) ? 5 : 1; endfunction
  function automatic shortint f3(input int v); return (v > 3) ? 5 : 1; endfunction
  function automatic byte f4(input int v); return (v > 3) ? 8'sd5 : -8'sd1; endfunction
  function automatic longint f5(input int v); return (v > 3) ? 64'd5 : 1; endfunction
  localparam A = f1(5), B = f1(1), C = f2(5), D = f2(1), E = f3(5), F = f3(1), G = f4(5), H = f4(1), I = f5(5), J = f5(1);
endmodule
