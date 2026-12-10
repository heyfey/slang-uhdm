module top(output logic [3:0] w);
  typedef enum logic [1:0] {KA, KB} k_t;
  logic [1:0] sv;
  assign sv = 2'd1;
  assign w[1:0] = sv;
  assign w[3:2] = '0;
endmodule
