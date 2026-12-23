module dut (input logic [7:0] a, input logic [7:0] b, input logic i, output logic [7:0] o);
  localparam real Q = 1.5;
  assign o = (Q ? 1'b1 : 1'b0) ? 8'd1 : 8'd2;
endmodule
