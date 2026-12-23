package pk; typedef logic [3:0] T; typedef T T2; endpackage
module top(output logic [3:0] y);
  import pk::*;
  T2 t [2];
  assign y = t[0];
endmodule
