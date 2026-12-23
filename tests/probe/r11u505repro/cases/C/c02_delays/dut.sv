`timescale 100ps/10ps
module top;
  logic a;
  initial begin
    #1s a = 1'b0;
    #1ms a = 1'b1;
    #1us a = 1'b0;
    #1ns a = 1'b1;
    #1ps a = 1'b0;
    #1fs a = 1'b1;
    #7fs a = 1'b0;
    #1.5ns a = 1'b1;
    #2.1ms a = 1'b0;
    #1_000ns a = 1'b1;
    #1500ps a = 1'b0;
    #2500ps a = 1'b1;
    #0.5ns a = 1'b0;
    #9200s a = 1'b1;
    #3.3ps a = 1'b0;
  end
endmodule
