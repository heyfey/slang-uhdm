module dut(input logic [9:0] x, output logic [9:0] y);
  typedef struct packed { logic [3:0] a; logic b; } t;
  wor t [1:0] w;
  assign w = x;
  assign w = ~x;
  assign y = w;
endmodule
