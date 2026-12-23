module child #(parameter int N = 2) (input logic [5*N-1:0] x, output logic [5*N-1:0] y);
  typedef struct packed { logic [3:0] a; logic b; } t;
  wire t [N-1:0] w;
  assign w = x;
  assign y = w;
endmodule
module dut(input logic [14:0] x, output logic [14:0] y, output logic [9:0] z);
  child #(3) c0(.x(x), .y(y));
  child #(2) c1(.x(x[9:0]), .y(z));
endmodule
