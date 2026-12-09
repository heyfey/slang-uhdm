module dut(input logic i, output logic [3:0] o);
  localparam real Q = 0.25;
  assign o = Q ? 4'd5 : 4'd2;
endmodule
