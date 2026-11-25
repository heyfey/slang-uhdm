module top();
  function automatic int fi(input int v); return (v > 3) ? 7 : 2; endfunction
  function automatic integer fg(input integer v); return (v > 3) ? 7 : 2; endfunction
  function automatic logic [7:0] fl(input int v); return (v > 3) ? 7 : 2; endfunction
  function automatic bit [3:0] fb(input int v); return (v > 3) ? 4'd7 : 4'd2; endfunction
  function automatic logic signed [7:0] fs(input int v); return (v > 3) ? -1 : 2; endfunction
  function automatic fn(input int v); return (v > 3) ? 1 : 0; endfunction
  localparam A = fi(5), B = fi(1), C = fg(5), D = fg(1), E = fl(5), F = fl(1);
  localparam G = fb(5), H = fb(1), I = fs(5), J = fs(1), K = fn(5), L = fn(1);
endmodule
