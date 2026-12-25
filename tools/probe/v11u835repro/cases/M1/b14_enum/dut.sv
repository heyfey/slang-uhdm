typedef enum logic [7:0] {A = 8'hA5, B = 8'h01} e_t;
parameter e_t P = A;
module top(output logic [31:0] o);
  assign o = P;
endmodule
