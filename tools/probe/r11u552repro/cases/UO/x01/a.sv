`include "arch.svh"
module router #(parameter ADDR_MASK = `AW'hFFFF0000) (output logic [31:0] o);
  assign o = ADDR_MASK;
endmodule
