typedef enum logic [1:0] { A, B, C } E;
module top #(parameter int N = 2)(input E [N-1:0] x, output logic o);
  assign o = x[0] == A;
endmodule
