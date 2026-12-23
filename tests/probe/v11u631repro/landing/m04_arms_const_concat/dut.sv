module dut (input logic [7:0] a, input logic [7:0] b, input logic i, output logic [7:0] o);
  localparam real Q = 1.5;
  assign o = Q ? {4'd3, 4'd1} : {4'd2, 4'd9};
endmodule
