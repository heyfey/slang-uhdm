`timescale 1ns/1ps
module dut(output logic o);
  class C;
    time t;
    function new(); t = 5ns; endfunction
  endclass
  C c = new;
  assign o = 1'b0;
endmodule
