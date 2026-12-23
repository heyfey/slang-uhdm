module dut(output logic [7:0] y);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  function automatic s_t f(input int x);
    s_t r;
    r.a = x[3:0];
    r.b = 4'd1;
    return r;
  endfunction
  localparam s_t P = f(3);
  assign y = P;
endmodule
