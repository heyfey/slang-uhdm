module dut (input logic [7:0] a, input logic [7:0] b, input logic i, output logic [7:0] o);
  localparam real Q = 1.5; localparam real R = 0.0;
  assign o = i ? (R ? 8'd1 : 8'd2) : 8'd3;
endmodule
