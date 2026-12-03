parameter bit signed [31:0] TCM = 'hFFFF0000;
module router #(parameter ADDR_MASK = 32'hFFFF0000) (output logic [31:0] o);
  assign o = ADDR_MASK;
endmodule
module top(output logic [31:0] o);
  router #(.ADDR_MASK(TCM)) r(.o(o));
endmodule
