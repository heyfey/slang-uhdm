module top(output logic [1:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = (i ^ 1);
  end
endmodule
