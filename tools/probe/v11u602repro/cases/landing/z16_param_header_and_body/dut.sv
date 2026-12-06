module top #(parameter N = 2, parameter logic [-1+N:0] H = '1) (input logic [7:0] a, output logic [7:0] y);
  parameter logic [(N+1):(0)] B = '0;
  localparam logic [~0+2:0] U = '1;
  assign y = a + H + B + U;
endmodule
