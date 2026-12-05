package pk; parameter real PR = 3.75; endpackage
module top(output wire [7:0] o); wire [7:0] w = pk::PR; assign o = w; endmodule
