typedef struct packed { logic [3:0] a; logic b; } t;
module dut(input logic [9:0] x, output logic [9:0] y);
  wire t [1:0] w;
  assign w = x;
  assign y = w;
endmodule
