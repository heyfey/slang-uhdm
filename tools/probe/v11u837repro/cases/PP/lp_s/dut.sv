module sink #(parameter Q = "A") (output logic [63:0] qo);
  localparam L = Q;
  assign qo = L;
endmodule
module top(output logic [63:0] qo);
  sink #(.Q(5)) u (.qo(qo));
endmodule
