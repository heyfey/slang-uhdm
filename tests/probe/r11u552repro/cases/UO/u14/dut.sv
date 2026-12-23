module router #(parameter ADDR_MASK = 32'hFFFF0000) (output logic [31:0] o);
  assign o = ADDR_MASK;
endmodule
module mid(output logic [31:0] o);
  localparam bit [31:0] LM = 'hFF00;
  router #(.ADDR_MASK(LM)) r(.o(o));
endmodule
module top(output logic [31:0] o);
  mid m(.o(o));
endmodule
