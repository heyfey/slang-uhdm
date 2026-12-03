`include "arch.svh"
module top(output logic [31:0] o);
  router #(.ADDR_MASK(TCM_MASK)) r(.o(o));
endmodule
