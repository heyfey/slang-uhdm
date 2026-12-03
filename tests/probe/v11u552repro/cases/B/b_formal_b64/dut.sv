parameter bit [31:0] TCM = 'hFFFF0000;
module router #(parameter bit [63:0] ADDR_MASK = 0) (output logic [63:0] o);
  assign o = ADDR_MASK;
endmodule
module top(output logic [63:0] o);
  router #(.ADDR_MASK(TCM)) r(.o(o));
endmodule
