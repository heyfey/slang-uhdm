module sink #(parameter Q = "A") (output logic [63:0] qo);
  assign qo = Q;
endmodule
module top(output logic [63:0] qo);
  localparam L = 5;
  sink #(.Q(L)) u (.qo(qo));
endmodule
