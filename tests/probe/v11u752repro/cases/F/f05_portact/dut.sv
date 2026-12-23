module leaf(input logic [3:0] a, output logic [3:0] o); assign o = a; endmodule
module sub(output logic [3:0] o); leaf l(.a('0), .o(o)); endmodule
module top(output logic [3:0] o); if (0) begin : g sub u(.o(o)); end endmodule
