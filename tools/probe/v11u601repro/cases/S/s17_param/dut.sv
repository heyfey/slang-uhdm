module dut(output int y);
  typedef struct { int a; int b; int c; } t;
  localparam t P = '{1, 2, 3};
  assign y = P.b;
endmodule
