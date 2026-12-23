package pk; parameter int W = 4; typedef logic [W-1:0] v_t; endpackage
module top(output logic [3:0] o);
  parameter pk::v_t P = 10/0;
  assign o = P;
endmodule
