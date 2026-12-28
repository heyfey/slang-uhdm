module top(output logic [3:0] u);
  parameter [3:0] P = 4'b0101;
  assign u = $clog2($countones(P));
endmodule
