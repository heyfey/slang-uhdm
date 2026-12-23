module top;
  typedef struct packed signed { bit [3:0] lo; bit [3:0] hi; } t;
  parameter t P = 8'hc8;
  int i = P;
endmodule
