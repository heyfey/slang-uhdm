module foo;
  for (genvar i = 0; i < 2; i = i + 1) begin : g
    logic baz;
  end
endmodule
module bar;
  foo f ();
endmodule
module top (output logic y);
  bar b ();
  initial b.f.g[1].baz = 1;
  assign y = 1'b0;
endmodule
