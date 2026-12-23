module dut #(parameter int W = 4, parameter type d_t = logic [W-1:0], parameter type b_t = struct packed { d_t a; logic b; }) (input logic [W:0] x, output logic [W:0] y);
  b_t v;
  assign v = x;
  assign y = v;
endmodule
