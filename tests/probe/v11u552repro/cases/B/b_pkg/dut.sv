package pk; parameter bit [15:0] TCM = 'hBEEF; endpackage
module router #(parameter ADDR_MASK = 16'h0) (output logic [15:0] o);
  assign o = ADDR_MASK;
endmodule
module top(output logic [15:0] o);
  router #(.ADDR_MASK(pk::TCM)) r(.o(o));
endmodule
