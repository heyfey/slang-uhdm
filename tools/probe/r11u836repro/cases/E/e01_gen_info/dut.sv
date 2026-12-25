module x(output o);
  assign o = 1'b0;
  generate
    $info("m");
  endgenerate
endmodule
