package pk; typedef logic [3:0] T; T pv [2]; endpackage
module top(output logic [3:0] y);
  assign y = pk::pv[0];
endmodule
