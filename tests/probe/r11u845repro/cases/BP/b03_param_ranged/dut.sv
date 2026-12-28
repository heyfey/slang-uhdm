module top(output logic [31:0] n);
  parameter [7:0] p = 3;
  assign n = $bits(p);
endmodule
