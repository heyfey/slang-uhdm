package pk;
  timeunit 1us; timeprecision 1ns;
  class C;
    time t = 5ns;
    real r = 3ms;
  endclass
endpackage
module dut(output logic o);
  pk::C c = new;
  assign o = 1'b0;
endmodule
