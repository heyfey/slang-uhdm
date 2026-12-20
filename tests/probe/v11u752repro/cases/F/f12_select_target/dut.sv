module sub(output logic [7:0] o); assign o[3:0] = '0; assign o[7:4] = 4'h1; endmodule
module top(output logic [7:0] o); if (0) begin : g sub u(.o(o)); end endmodule
