parameter bit [7:0] TCM_MASK = 'b1010;
module router #(parameter ADDR_MASK = 8'h05) (output logic [31:0] o);
  assign o = ADDR_MASK;
endmodule
module top(output logic [31:0] o);
  router #(.ADDR_MASK(TCM_MASK)) r(.o(o));
endmodule
