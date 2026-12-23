package pk; typedef logic [3:0] v_t; endpackage
module top (output logic [3:0] o);
  parameter pk::v_t P = 10/0;
  assign o = P;
endmodule
