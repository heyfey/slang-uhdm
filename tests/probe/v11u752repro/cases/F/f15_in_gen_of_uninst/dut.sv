module sub(output logic [3:0] o); if (1) begin : gg assign o = '0; end endmodule
module top(output logic [3:0] o); if (0) begin : g sub u(.o(o)); end endmodule
