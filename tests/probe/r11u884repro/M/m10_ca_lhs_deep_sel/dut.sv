module foo;
  for (genvar i = 0; i < 2; i = i + 1) begin : g
    logic [1:0] baz;
  end
endmodule
module bar;
  foo f ();
endmodule
module top (output logic y);
  bar b ();
  assign b.f.g[1].baz[0] = 1'b1;
  assign y = 1'b0;
endmodule
