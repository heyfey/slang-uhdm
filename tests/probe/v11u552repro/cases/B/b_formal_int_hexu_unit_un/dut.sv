parameter TCM = 'hFFFF0000;
module router #(parameter int ADDR_MASK = 0) (output logic [31:0] o);
  assign o = ADDR_MASK;
endmodule
module top(output logic [31:0] o);
  router #(.ADDR_MASK(TCM)) r(.o(o));
endmodule
