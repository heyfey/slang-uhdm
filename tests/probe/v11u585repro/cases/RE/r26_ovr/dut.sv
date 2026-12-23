module c #(parameter real P = 1.5)(output wire [7:0] o); wire [7:0] w = P; assign o = w; endmodule
module top(output wire [7:0] o); c #(.P(2.25)) u(.o(o)); endmodule
