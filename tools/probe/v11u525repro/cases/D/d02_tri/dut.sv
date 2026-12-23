module dut(input logic [14:0] x, output logic [14:0] y);
  typedef struct packed { logic [3:0] a; logic b; } t;
  tri t [2:0] w;
  assign w = x;
  assign y = w;
endmodule
