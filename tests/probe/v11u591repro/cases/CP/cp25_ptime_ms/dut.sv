`timescale 1ms/1us
module dut(output logic o);
  class C;
    time t = 5ns;
  endclass
  C c = new;
  assign o = 1'b0;
endmodule
