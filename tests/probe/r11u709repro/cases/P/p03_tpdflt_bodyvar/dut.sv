module dut #(parameter int W = 4, parameter type d_t = logic [W-1:0], parameter type s_t = struct packed { d_t a; logic b; }) (input logic [W:0] x, output logic [W:0] y);
  s_t v;
  d_t q;
  assign v = x;
  assign y = v;
  assign q = x[W:1];
endmodule
