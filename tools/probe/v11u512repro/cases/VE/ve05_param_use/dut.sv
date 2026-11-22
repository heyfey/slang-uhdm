module top();
  typedef enum int unsigned {X, Y[5:3], Z} e_t;
  localparam e_t P = Y4;
  localparam int I = Y3;
  e_t v = P;
endmodule
