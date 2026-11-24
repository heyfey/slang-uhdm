module dut(input logic [19:0] x, output logic [19:0] y);
  typedef struct packed { logic [3:0] a; logic b; } t;
  wire t [1:0][1:0] w;
  assign w = x;
  assign y = w;
endmodule
