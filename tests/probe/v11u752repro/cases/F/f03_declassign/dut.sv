module sub(output logic [3:0] o); wire [3:0] w = '0; assign o = w; endmodule
module top(output logic [3:0] o); if (0) begin : g sub u(.o(o)); end endmodule
