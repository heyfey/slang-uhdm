module dut #(parameter type b_t = struct packed { logic [3:0] h; logic [1:0] a; }) (input logic [5:0] x, output logic [3:0] y);
  b_t v;
  always_comb v = x;
  assign y = v.h;
endmodule
