parameter int TCM_MASK = 'h00F0;
module router #(parameter ADDR_MASK = 32'h0) (output logic [31:0] o);
  assign o = ADDR_MASK;
endmodule
module top(output logic [31:0] o);
  router #(.ADDR_MASK(TCM_MASK)) r(.o(o));
endmodule
