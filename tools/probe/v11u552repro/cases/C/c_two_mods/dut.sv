parameter logic [7:0] A = 8'h5A;
module ch (output logic o); localparam logic [3:0] M = A; assign o = 1'b0; endmodule
module top(output logic o); localparam int N = A; ch u(.o(o)); endmodule
