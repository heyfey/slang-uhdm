parameter logic [7:0] A = 8'h5A;
module ch (output logic o); localparam M = A; assign o = 1'b0; endmodule
module top(output logic o, output logic o2); ch u(.o(o)); ch v(.o(o2)); endmodule
