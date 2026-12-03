typedef enum logic [1:0] {X0, X1, X2} e_t;
parameter e_t A = X1;
module top(output logic o);
  localparam logic [3:0] M = A;
  assign o = 1'b0;
endmodule
