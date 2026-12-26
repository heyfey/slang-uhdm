package pk;
  parameter Q = "A";
endpackage
module top(output logic [63:0] qo);
  assign qo = pk::Q;
endmodule
