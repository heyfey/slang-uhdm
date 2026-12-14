module dut #(parameter int W = 4) (output logic [4*(2**W)-1:0] o);
  typedef logic [3:0] ent_t;
  typedef ent_t [2**W-1:0] map_t;
  localparam map_t P = '0;
  assign o = P;
endmodule
