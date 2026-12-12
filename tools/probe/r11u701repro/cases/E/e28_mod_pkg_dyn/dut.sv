package pk; typedef logic [3:0] T; endpackage
module top(output logic [3:0] y);
  import pk::*;
  T t [];
  assign y = 4'h0;
endmodule
