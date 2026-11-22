module top;
  timeunit 1ps;
  timeprecision 1ps;
  child #(.P(5ns)) u();
endmodule
module child #(parameter time P = 3ns);
  timeunit 10ns;
  timeprecision 1ns;
  time q = P;
endmodule
