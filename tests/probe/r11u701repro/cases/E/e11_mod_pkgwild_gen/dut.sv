package pk; typedef logic [3:0] T; endpackage
module top(input logic [3:0] a, output logic [3:0] y);
  import pk::*;
  for (genvar g = 0; g < 2; g++) begin : gb
    T t [2];
    assign t[0] = a;
  end
  assign y = gb[0].t[0];
endmodule
