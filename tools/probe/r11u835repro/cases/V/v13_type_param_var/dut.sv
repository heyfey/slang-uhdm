module top #(parameter type t_t = logic [3:0])
            (input logic [3:0] t, output logic [3:0] y);
  t_t x = 8'h42;
  assign y = x ^ t;
endmodule
