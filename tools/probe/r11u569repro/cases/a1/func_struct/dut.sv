module dut #(parameter int W = 8) (output logic [31:0] o);
  typedef logic [W-1:0] t_t;
  function automatic logic [31:0] f(input logic [31:0] v);
    typedef struct packed { t_t a; logic b; } s_t;
    s_t y;
    y = v;
    return y.a;
  endfunction
  assign o = f(5);
endmodule
