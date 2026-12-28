module top(output logic [3:0] u);
  parameter [3:0] P = 4'b0101;
  if (1) begin : g
    assign u = $countones(P);
  end
endmodule
