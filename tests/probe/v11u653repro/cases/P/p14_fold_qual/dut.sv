package pk;
  typedef enum logic [1:0] {KA, KB} k_t;
endpackage
module top import pk::*; (output logic [3:0] w);
  assign w[1:0] = pk::KB;
  assign w[3:2] = '0;
endmodule
