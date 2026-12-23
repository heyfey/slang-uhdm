module dut (output logic [7:0] y);
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } s_t;
  function automatic s_t f(logic [3:0] g);
    s_t d;
    d[7:4] = 4'h3;
    d.lo = g;
    return d;
  endfunction
  assign y = f(4'h9);
endmodule
