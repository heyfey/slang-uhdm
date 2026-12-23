module dut(output logic o);
  timeunit 1ps; timeprecision 1fs;
  class C;
    time t = 5ns;
  endclass
  C c = new;
  assign o = 1'b0;
endmodule
