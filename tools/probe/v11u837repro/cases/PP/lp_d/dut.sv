module sink #(parameter Q = 102) (output logic [63:0] qo);
  localparam L = Q;
  assign qo = L;
endmodule
module top(output logic [63:0] qo);
  sink #(.Q("B")) u (.qo(qo));
endmodule
