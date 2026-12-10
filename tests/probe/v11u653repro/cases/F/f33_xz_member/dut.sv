module top(output logic [7:0] bus);
  typedef enum logic [3:0] {X0 = 4'b0000, X1 = 4'b10x0} x_t;
  assign bus[3:0] = X1;
endmodule
