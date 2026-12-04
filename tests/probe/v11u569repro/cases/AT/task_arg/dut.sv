module dut #(parameter int W = 8) (input logic [31:0] i, output logic [31:0] o);
  typedef logic [W-1:0] t_t;
  typedef struct packed { t_t a; logic b; } s_t;
  function automatic logic [31:0] f(input s_t v);
    s_t t;
    t = v;
    return t.a;
  endfunction
  assign o = f(s_t'(i));
endmodule
