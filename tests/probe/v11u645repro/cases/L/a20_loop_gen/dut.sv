module top(output logic [3:0] o);
  let A = 1;
  for (genvar i = 0; i < 4; i++) begin : g
    assign o[i] = A;
  end
endmodule
