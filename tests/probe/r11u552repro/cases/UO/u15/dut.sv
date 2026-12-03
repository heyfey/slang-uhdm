package pk;
  parameter bit [31:0] TCM_MASK = 'hFFFF0000;
endpackage
module router #(parameter ADDR_MASK = 32'hFFFF0000) (output logic [31:0] o);
  assign o = ADDR_MASK;
endmodule
module top(output logic [31:0] o);
  router #(.ADDR_MASK(pk::TCM_MASK)) r(.o(o));
endmodule
