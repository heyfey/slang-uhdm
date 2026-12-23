module dut #(parameter int W = 4, parameter type d_t = logic [W-1:0]) (input logic [W:0] x, output logic [W:0] y);
  typedef struct packed { d_t a; logic b; } s_t;
  function automatic s_t mk(logic [W:0] t); return s_t'(t); endfunction
  assign y = mk(x);
endmodule
