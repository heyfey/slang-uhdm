typedef enum logic [1:0] { A, B, C } E;
module top(input E [1:0][1:0] x, output logic o);
  assign o = x[0][0] == A;
endmodule
