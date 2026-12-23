module top (output logic q, output logic r);
  generate
    initial fork
      q = 1'b0;
      r = 1'b1;
    join
  endgenerate
endmodule
