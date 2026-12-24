package pk;
  typedef enum logic [62:0] {KA = 4'd1 << 59, KB = 1} k_e;
endpackage
module dut (output logic o);
  import pk::*;
  k_e k;
  assign o = k[0];
endmodule
