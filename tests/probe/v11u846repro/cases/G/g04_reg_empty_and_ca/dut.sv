module top(input logic a, output logic y, output logic z);
  generate
  endgenerate
  assign y = a;
  generate
    assign z = ~a;
  endgenerate
endmodule
