module sink #(parameter Q = 102) (output logic [31:0] qo);
  assign qo = Q;
endmodule
module top(output logic [31:0] qo, output logic [31:0] ro);
  sink #(.Q("B")) u (.qo(qo));
  sink #(.Q(7)) v (.qo(ro));
endmodule
