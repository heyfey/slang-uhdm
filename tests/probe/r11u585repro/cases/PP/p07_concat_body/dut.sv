`define CAT {a, b}
module dut (input logic [3:0] a, input logic [3:0] b, output logic [7:0] o, output logic [3:0] p);
  assign o = `CAT; assign p = a;
endmodule
