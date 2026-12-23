package pk;
  typedef enum logic [1:0] {KA, KB = 2'd2} k_t;
endpackage
module top(output logic [7:0] bus);
  import pk::*;
  assign bus[1:0] = pk::KB;
endmodule
