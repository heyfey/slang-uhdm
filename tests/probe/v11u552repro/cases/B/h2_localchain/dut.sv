module l0 #(parameter P0 = 0) (output logic [31:0] o); assign o = P0; endmodule
module l1 #(parameter bit [31:0] P1 = 'hFF00) (output logic [31:0] o);
  localparam bit [23:0] L1 = 'hABCDEF;
  l0 #(.P0(L1)) u(.o(o));
endmodule
module top(output logic [31:0] o); l1 u(.o(o)); endmodule
