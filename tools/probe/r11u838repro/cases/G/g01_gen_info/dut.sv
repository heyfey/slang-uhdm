module top(input logic a, output logic b);
  assign b = a;
  generate
    $info("x");
  endgenerate
endmodule
