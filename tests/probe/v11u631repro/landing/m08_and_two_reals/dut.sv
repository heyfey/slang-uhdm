module dut (input logic [7:0] a, input logic [7:0] b, input logic i, output logic [0:0] o);
  localparam real Q = 1.5; localparam real R = 0.5;
  assign o = Q && R;
endmodule
