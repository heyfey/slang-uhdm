package pk;
  typedef enum logic [31:0] {KA = 31'd1 << 1, KB = 1} k_e;
endpackage
module dut (output logic o);
  import pk::*;
  k_e k;
  assign o = k[0];
endmodule
