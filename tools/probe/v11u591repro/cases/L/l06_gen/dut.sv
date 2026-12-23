`timescale 1ns/1ps
module dut(output logic [63:0] o);
  time t;
  if (1) begin : g
    assign t = 4ns;
  end
  assign o = t;
endmodule
