module dut (input logic [3:0] i, output logic [3:0] o);
  typedef logic [3:0] ent_t;
  typedef ent_t [15:0] map_t;
  localparam map_t T = '0;
  assign o = T[i];
endmodule
