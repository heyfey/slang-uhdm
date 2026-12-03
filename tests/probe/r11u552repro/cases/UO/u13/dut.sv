parameter bit [31:0] TCM_MASK = 'hFFFF0000;
module router #(parameter logic [31:0] ADDR_MASK = '0) (output logic [31:0] o);
  assign o = ADDR_MASK;
endmodule
module top(output logic [31:0] o);
  router #(.ADDR_MASK(TCM_MASK)) r(.o(o));
endmodule
