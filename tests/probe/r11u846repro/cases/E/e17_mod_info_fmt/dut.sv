module m(input logic a, output logic o);
  assign o = a;
  $info("w=%0d", $bits(a));
endmodule
