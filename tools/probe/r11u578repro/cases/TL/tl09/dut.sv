`timescale 1ns/1ps
module dut(output logic [63:0] t);
  if (1) begin : g
    assign t = 4ns;
  end
endmodule
