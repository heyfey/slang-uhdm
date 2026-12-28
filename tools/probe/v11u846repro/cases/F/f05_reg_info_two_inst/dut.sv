module sub(input logic a, output logic y);
  generate
    $info("hi");
  endgenerate
  assign y = a;
endmodule
module top(input logic a, output logic y, output logic z);
  sub u1(.a(a), .y(y));
  sub u2(.a(a), .y(z));
endmodule
