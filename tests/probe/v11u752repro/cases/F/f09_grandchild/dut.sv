module leaf(output logic [3:0] o); assign o = '0; endmodule
module sub(output logic [3:0] o); leaf l(.o(o)); endmodule
module top(output logic [3:0] o); if (0) begin : g sub u(.o(o)); end endmodule
