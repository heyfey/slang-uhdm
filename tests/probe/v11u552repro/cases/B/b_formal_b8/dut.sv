parameter bit [31:0] TCM = 'hFFFF0000;
module router #(parameter logic [7:0] ADDR_MASK = 0) (output logic [7:0] o);
  assign o = ADDR_MASK;
endmodule
module top(output logic [7:0] o);
  router #(.ADDR_MASK(TCM)) r(.o(o));
endmodule
