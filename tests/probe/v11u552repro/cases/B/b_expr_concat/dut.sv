parameter bit [15:0] TCM = 'hFFFF;
module router #(parameter ADDR_MASK = 32'hFFFF0000) (output logic [31:0] o);
  assign o = ADDR_MASK;
endmodule
module top(output logic [31:0] o);
  router #(.ADDR_MASK({TCM, 16'h0})) r(.o(o));
endmodule
