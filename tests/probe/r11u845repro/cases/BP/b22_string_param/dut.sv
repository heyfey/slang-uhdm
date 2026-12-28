module top(output logic [31:0] n);
  parameter p = "ab";
  assign n = $bits(p);
endmodule
