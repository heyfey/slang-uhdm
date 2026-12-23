module top(output logic [3:0] w);
  typedef enum logic [1:0] {KA, KB} k_t;
  assign {w[1:0]} = KB;
  assign w[3:2] = '0;
endmodule
