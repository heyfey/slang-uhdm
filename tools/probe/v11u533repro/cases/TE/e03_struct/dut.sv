module top();
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef logic [11:0] w_t;
  function automatic s_t fs(input int x); return (x > 0) ? 8'h12 : 8'h34; endfunction
  function automatic w_t fw(input int x); return (x > 0) ? 12'hABC : 12'h1; endfunction
  function automatic w_t fw2(input int x); return (x > 0) ? 5 : 6; endfunction
  localparam s_t A = fs(1), B = fs(0);
  localparam w_t C = fw(1), D = fw(0), E = fw2(1), F = fw2(0);
endmodule
