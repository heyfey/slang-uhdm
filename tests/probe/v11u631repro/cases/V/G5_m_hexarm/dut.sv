module dut(input logic i, output logic [7:0] o);
  localparam real Q = 3.0;
  assign o = Q ? 8'hA5 : 8'h0;
endmodule
