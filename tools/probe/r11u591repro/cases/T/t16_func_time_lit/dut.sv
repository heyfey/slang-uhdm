`timescale 1ns/1ps
module dut(output logic [63:0] o);
  function automatic time f();
    time t = 5ns;
    return t;
  endfunction
  assign o = f();
endmodule
