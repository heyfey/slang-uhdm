package pk;
  typedef enum logic [3:0] {KA = 1'd1 << 3, KB = 1} k_e;
endpackage
module dut (output logic o);
  import pk::*;
  k_e k;
  assign o = k[0];
endmodule
