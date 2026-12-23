package pk;
  typedef enum logic [2:0] { NoKey, SecretManufKey } key_sel_e;
  typedef logic [2:0] t3;
  localparam logic [2:0] K = key_sel_e'('0);
endpackage
module dut import pk::*; (output logic [7:0] o);
  assign o = 8'(K);
endmodule
