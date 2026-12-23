module top(output logic [3:0] o);
  let A = 1;
  if (1) begin : g
    always_comb o = A;
  end
endmodule
