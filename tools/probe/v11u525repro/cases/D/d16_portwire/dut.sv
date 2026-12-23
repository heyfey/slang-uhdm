typedef struct packed { logic [3:0] a; logic b; } t;
module dut(input wire t [1:0] x, output wire t [1:0] y);
  assign y = x;
endmodule
