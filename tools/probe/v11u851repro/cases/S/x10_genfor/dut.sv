module top(output logic [3:0] u);
  parameter [3:0] P = 4'b0101;
  parameter [3:0] Q = 4'b0011;
  for (genvar g = 0; g < 3; g++) begin : gg
    wire [3:0] t = $countones(P);
  end
  assign u = 0;
endmodule
