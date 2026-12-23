`timescale 1ns/1ps
module dut (output logic [63:0] o);
  if (1) begin : g
    assign o = 2ns;
  end
endmodule
