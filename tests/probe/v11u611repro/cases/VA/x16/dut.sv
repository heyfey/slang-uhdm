module dut #(parameter type e_t = logic [1:0], parameter type b_t = struct packed { logic [3:0] h; e_t a; }) (input logic [5:0] x, output logic [5:0] y);
  b_t v;
  e_t w;
  assign v = x;
  assign y = v;
  assign w = x[1:0];
endmodule
