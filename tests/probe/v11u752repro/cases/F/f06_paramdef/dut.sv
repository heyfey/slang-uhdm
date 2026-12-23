module sub #(parameter logic [3:0] P = '0)(output logic [3:0] o); assign o = P; endmodule
module top(output logic [3:0] o); if (0) begin : g sub u(.o(o)); end endmodule
