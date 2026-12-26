module sink #(parameter Q = 102) (output logic [31:0] qo);
  assign qo = Q;
endmodule
module top(output logic [31:0] qo);
  sink #("B") u (.qo(qo));
endmodule
