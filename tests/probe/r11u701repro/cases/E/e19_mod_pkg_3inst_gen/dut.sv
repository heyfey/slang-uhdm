package pk; typedef logic [3:0] T; endpackage
module sub(output logic [3:0] y);
  import pk::*;
  T t [2];
  assign y = t[0];
endmodule
module top(output logic [3:0] y [3]);
  for (genvar g = 0; g < 3; g++) begin : gb
    sub u(y[g]);
  end
endmodule
