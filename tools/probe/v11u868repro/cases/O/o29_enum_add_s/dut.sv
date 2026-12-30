module top(output [7:0] y);
  typedef enum logic [1:0] {E0, E1} e_t;
  assign y[3:0] = E1 + 1;
endmodule
