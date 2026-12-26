module sink #(parameter Q = 102) (output logic [63:0] qo);
  assign qo = Q;
endmodule
module top(output logic [63:0] qo);
  localparam L = "B";
  sink #(.Q(L)) u (.qo(qo));
endmodule
