package pk; typedef logic [3:0] T; endpackage
module top(output logic [3:0] y);
  import pk::*;
  T t [2][3];
  assign y = t[0][1];
endmodule
