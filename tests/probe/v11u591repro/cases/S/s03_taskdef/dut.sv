`timescale 1ns/1ps
module dut(output logic o);
  task automatic tk(input time d = 5ns);
    #d;
  endtask
  initial tk();
  assign o = 1'b0;
endmodule
