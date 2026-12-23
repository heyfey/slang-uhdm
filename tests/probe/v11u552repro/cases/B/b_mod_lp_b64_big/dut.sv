parameter bit [63:0] TCM = 'hFFFFFFFF00000000;
module router #(parameter ADDR_MASK = 64'h0) (output logic [63:0] o);
  assign o = ADDR_MASK;
endmodule
module top(output logic [63:0] o);
  router #(.ADDR_MASK(TCM)) r(.o(o));
endmodule
