package pk;
  typedef enum logic [3:0] {KA = 4'd5 << 0, KB = 1} k_e;
endpackage
module dut (output logic o);
  import pk::*;
  k_e k;
  assign o = k[0];
endmodule
