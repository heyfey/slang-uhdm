module top(input logic a, output logic y);
  generate
    typedef logic [3:0] t;
  endgenerate
  assign y = a;
endmodule
