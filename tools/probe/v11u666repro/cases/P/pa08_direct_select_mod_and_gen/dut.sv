package pkg;
  parameter logic [1:0] P = 2'b10;
endpackage
module top (output logic a, output logic b [2]);
  assign a = pkg::P[1];
  for (genvar i = 0; i < 2; i++) begin : g
    assign b[i] = pkg::P[1];
  end
endmodule
