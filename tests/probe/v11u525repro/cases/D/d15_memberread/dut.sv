module dut(input logic [9:0] x, output logic [3:0] y, output logic z);
  typedef struct packed { logic [3:0] a; logic b; } t;
  wire t [1:0] w;
  assign w = x;
  assign y = w[1].a;
  assign z = w[0].b;
endmodule
