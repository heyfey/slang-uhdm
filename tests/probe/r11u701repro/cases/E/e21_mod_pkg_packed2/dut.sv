package pk; typedef logic [1:0][3:0] T; endpackage
module top(output logic [7:0] y);
  import pk::*;
  T t [2];
  assign y = t[0];
endmodule
