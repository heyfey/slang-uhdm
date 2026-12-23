module dut(input logic [14:0] x, output logic [14:0] y);
  typedef struct packed { logic [3:0] a; logic b; } t;
  wire t [2:0] w = x;
  assign y = w;
endmodule
