module dut #(parameter type e_t = logic [1:0], parameter type b_t = struct packed { logic [3:0] h; e_t [1:0] a; }) (input logic [7:0] x, output logic [7:0] y);
  b_t v;
  assign v = x;
  assign y = v;
endmodule
