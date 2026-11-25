module top();
  localparam P = 4;
  localparam logic [7:0] M = 8'h5a;
  function automatic int c1(input int v); return (v[0]) ? 1 : 2; endfunction
  function automatic int c2(input int v); return (v > P) ? 1 : 2; endfunction
  function automatic int c3(input int v); return ($clog2(v) > 2) ? 1 : 2; endfunction
  function automatic int c4(input int v); return (M[v]) ? 1 : 2; endfunction
  function automatic int c5(input logic [7:0] v); return (v[3:0] == 4'h5) ? 1 : 2; endfunction
  function automatic int c6(input int v); return (!v && 1) ? 1 : 2; endfunction
  function automatic int c7(input int v); return v ? 1 : 2; endfunction
  function automatic int c8(input int v); return ({v[1], v[0]} == 2'b11) ? 1 : 2; endfunction
  localparam A1 = c1(3), A2 = c1(2), B1 = c2(5), B2 = c2(1), C1 = c3(8), C2 = c3(2);
  localparam D1 = c4(1), D2 = c4(0), E1 = c5(8'h15), E2 = c5(8'h0), F1 = c6(0), F2 = c6(1);
  localparam G1 = c7(0), G2 = c7(3), H1 = c8(3), H2 = c8(1);
endmodule
