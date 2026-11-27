// packed struct local, member and bit writes
module dut (output logic [7:0] y);
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } s_t;
  function automatic s_t f(logic [3:0] g);
    s_t d;
    d = '0;
    d[7] = g[0];
    d[3:0] = g;
    return d;
  endfunction
  assign y = f(4'b1001);
endmodule
