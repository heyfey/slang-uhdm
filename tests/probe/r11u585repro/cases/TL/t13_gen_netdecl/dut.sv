`timescale 1ns/1ps
module dut (output logic [63:0] o);
  if (1) begin : g
    wire [63:0] w = 2ns;
    assign o = w;
  end
endmodule
