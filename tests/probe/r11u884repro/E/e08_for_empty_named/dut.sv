module top (input logic a, output logic b);
  assign b = a;
  for (genvar i = 0; i < 3; i++) begin : g
  end
endmodule
