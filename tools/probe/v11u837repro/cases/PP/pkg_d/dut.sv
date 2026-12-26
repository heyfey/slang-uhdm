package pk;
  parameter Q = 102;
endpackage
module top(output logic [63:0] qo);
  assign qo = pk::Q;
endmodule
