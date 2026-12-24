package pk;
  typedef enum logic [32:0] {KA = 32'd1 << 1, KB = 1} k_e;
endpackage
module dut (output logic o);
  import pk::*;
  k_e k;
  assign o = k[0];
endmodule
