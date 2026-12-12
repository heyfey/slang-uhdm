package pk; typedef reg [3:0] T; endpackage
module top(output logic [3:0] y);
  import pk::*;
  T t [2];
  assign y = t[0];
endmodule
