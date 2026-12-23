package pk; typedef logic [3:0] T; endpackage
module top(output logic [3:0] y);
  import pk::*;
  var T t [2];
  assign y = t[0];
endmodule
