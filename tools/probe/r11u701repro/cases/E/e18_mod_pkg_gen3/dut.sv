package pk; typedef logic [3:0] T; endpackage
module top(output logic [3:0] y);
  for (genvar g = 0; g < 3; g++) begin : gb
    pk::T t [2];
  end
  assign y = gb[0].t[0];
endmodule
