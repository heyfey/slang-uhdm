package p;
  timeunit 1ns;
  timeprecision 1ps;
  class C;
    time t = 6ns;
  endclass
endpackage
module top;
p::C c;
endmodule
