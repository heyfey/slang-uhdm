parameter bit [31:0] TCM = 'hFFFF0000;
module l0 #(parameter type T = logic [31:0], parameter T P0 = 0) (output logic [31:0] o); assign o = P0; endmodule
module top(output logic [31:0] o); l0 #(.P0(TCM)) u(.o(o)); endmodule
