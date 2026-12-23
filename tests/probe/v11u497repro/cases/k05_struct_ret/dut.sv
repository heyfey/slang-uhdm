module dut(input int a, output logic [7:0] y);
  typedef struct packed { logic [3:0] p; logic [3:0] q; } s_t;
  function automatic s_t f(int x);
    s_t r;
    r.p = 4'd1;
    r.q = 4'd2;
    return r;
  endfunction
  assign y = f(a);
endmodule
