parameter bit [31:0] TCM = 'hFFFF0000;
module l0 #(parameter  P0 = 0) (output logic [31:0] o); assign o = P0; endmodule
module l1 #(parameter bit [15:0] P1 = 0) (output logic [31:0] o); l0 #(.P0(P1)) u(.o(o)); endmodule
module l2 #(parameter bit [15:0] P2 = 0) (output logic [31:0] o); l1 #(.P1(P2)) u(.o(o)); endmodule
module top(output logic [31:0] o); l2 #(.P2(TCM)) u(.o(o)); endmodule
