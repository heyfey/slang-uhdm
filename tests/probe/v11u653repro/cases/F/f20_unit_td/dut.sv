typedef enum logic [2:0] {U0, U1 = 3'd5} ut_t;
module top(output logic [7:0] bus);
  assign bus[2:0] = U1;
endmodule
