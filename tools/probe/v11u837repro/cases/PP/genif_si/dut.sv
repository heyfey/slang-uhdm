module sink #(parameter Q = "A") (output logic [63:0] qo);
  assign qo = Q;
endmodule
module top #(parameter E = 1) (output logic [63:0] qo);
  if (E) begin : g
    sink #(.Q(5)) u (.qo(qo));
  end
endmodule
