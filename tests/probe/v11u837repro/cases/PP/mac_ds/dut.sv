`define OV "B"
module sink #(parameter Q = 102) (output logic [63:0] qo);
  assign qo = Q;
endmodule
module top(output logic [63:0] qo);
  sink #(.Q(`OV)) u (.qo(qo));
endmodule
