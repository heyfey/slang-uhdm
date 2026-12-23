package pk; typedef logic [3:0] T; endpackage
module top(output logic [3:0] y);
  import pk::*;
  T t [2] = '{4'h1, 4'h2};
  assign y = t[0];
endmodule
