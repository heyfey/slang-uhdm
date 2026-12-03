parameter bit [31:0] TCM = 'hFFFF0000;
parameter bit [31:0] K = 'd3;
module router #(parameter ADDR_MASK = 32'hFFFF0000) (output logic [31:0] o);
  assign o = ADDR_MASK;
endmodule
module top(output logic [31:0] o);
  router #(.ADDR_MASK(TCM - K)) r(.o(o));
endmodule
