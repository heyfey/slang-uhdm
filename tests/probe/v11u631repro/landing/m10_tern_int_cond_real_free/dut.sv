module dut (input logic [7:0] a, input logic [7:0] b, input logic i, output logic [7:0] o);
  localparam int K = 1;
  assign o = K ? 8'd1 : 8'd2;
endmodule
