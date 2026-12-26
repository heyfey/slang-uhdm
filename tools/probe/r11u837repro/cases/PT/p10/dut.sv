module sink #(parameter Q = 102) (output logic [31:0] qo);
  assign qo = Q;
endmodule
module top(output logic [31:0] qo);
  localparam S = "B";
  sink #(.Q(S)) u (.qo(qo));
endmodule
