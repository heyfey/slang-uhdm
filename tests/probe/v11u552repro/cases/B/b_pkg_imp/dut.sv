package pk; localparam logic [11:0] TCM = 'hABC; endpackage
import pk::*;
module router #(parameter ADDR_MASK = 12'h0) (output logic [11:0] o);
  assign o = ADDR_MASK;
endmodule
module top(output logic [11:0] o);
  router #(.ADDR_MASK(TCM)) r(.o(o));
endmodule
