module dut (input logic [7:0] a, input logic [7:0] b, input logic i, output logic [15:0] o);
  localparam real Q = 0.0;
  assign o = Q ? 8'd1 : 8'd2;
endmodule
