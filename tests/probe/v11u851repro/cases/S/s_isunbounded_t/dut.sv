module top(output logic [3:0] u);
  parameter logic [3:0] P = 4'b0101;
  assign u = $isunbounded(P);
endmodule
