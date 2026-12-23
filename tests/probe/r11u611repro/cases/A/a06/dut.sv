module dut #(parameter int W = 4, parameter type d_t = logic [W-1:0]) (input logic [W-1:0] x, output logic [W-1:0] y);
  typedef union packed { d_t a; logic [W-1:0] b; } u_t;
  u_t v;
  assign v = x;
  assign y = v;
endmodule
