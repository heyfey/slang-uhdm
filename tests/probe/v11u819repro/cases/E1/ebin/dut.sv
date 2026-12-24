package pk;
  typedef enum logic [6:0] {KA = 4'b0101 << 3, KB = 1} k_e;
endpackage
module dut (output logic o);
  import pk::*;
  k_e k;
  assign o = k[0];
endmodule
