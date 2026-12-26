module sink #(parameter Q = $clog2(8)) (output logic [63:0] qo);
  assign qo = Q;
endmodule
module top(output logic [63:0] qo);
  sink #(.Q(64'hFFFF_FFFF_FFFF)) u (.qo(qo));
endmodule
