module dut(input int a, output int y);
  typedef struct packed { logic [3:0] p; logic [3:0] q; } s_t;
  function automatic int f(int x);
    s_t s;
    int u;
    s.p = 4'd1;
    u = 5;
    return s + u;
  endfunction
  assign y = f(a);
endmodule
