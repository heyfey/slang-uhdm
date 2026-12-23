package pk; typedef logic [3:0] T; endpackage
module top import pk::*; (input T a [2], output logic [3:0] y);
  assign y = a[0];
endmodule
