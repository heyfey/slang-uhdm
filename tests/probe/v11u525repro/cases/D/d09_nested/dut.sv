module dut(input logic [11:0] x, output logic [11:0] y);
  typedef struct packed { logic [3:0] a; logic b; } t;
  typedef struct packed { t s; logic c; } tn;
  wire tn [1:0] w;
  assign w = x;
  assign y = w;
endmodule
