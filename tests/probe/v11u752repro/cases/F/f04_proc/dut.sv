module sub(output logic [3:0] o); always_comb o = '0; endmodule
module top(output logic [3:0] o); if (0) begin : g sub u(.o(o)); end endmodule
