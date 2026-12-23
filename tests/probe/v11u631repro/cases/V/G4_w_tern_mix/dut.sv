module dut(input logic i, output logic [7:0] o);
  localparam real Q = 2.0;
  assign o = Q ? 8'd3 : 4'd1;
endmodule
