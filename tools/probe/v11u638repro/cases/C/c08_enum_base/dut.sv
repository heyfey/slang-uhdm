localparam int W = 2;
typedef enum logic [W-1:0] { A, B } E;
module top(input E [1:0] x, output logic o);
  assign o = x[0] == A;
endmodule
