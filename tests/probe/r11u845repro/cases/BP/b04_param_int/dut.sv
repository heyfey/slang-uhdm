module top(output logic [31:0] n);
  parameter int p = 3;
  assign n = $bits(p);
endmodule
