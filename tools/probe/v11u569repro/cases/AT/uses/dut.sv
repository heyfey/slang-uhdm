module dut #(parameter int W = 8) (input logic [31:0] i, output logic [31:0] o, output int n);
  typedef logic [W-1:0] t_t;
  typedef struct packed { t_t a; logic b; } s_t;
  localparam type T = s_t;
  localparam s_t P = '0;
  function automatic s_t f(s_t v); return v; endfunction
  wire s_t w;
  T v;
  assign w = s_t'(i);
  assign v = f(w);
  assign n = $bits(s_t);
  assign o = v ^ P;
endmodule
