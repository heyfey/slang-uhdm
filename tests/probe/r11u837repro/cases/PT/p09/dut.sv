module sink #(parameter Q = 102) (output logic [31:0] qo);
  assign qo = Q;
endmodule
module top(output logic [95:0] qo);
  for (genvar i = 0; i < 3; i++) begin : g
    sink #(.Q("B")) u (.qo(qo[i*32 +: 32]));
  end
endmodule
