module dut_top (input [7:0] v, output o);
  mid m ();
  defparam m.P = 4;
endmodule
module mid #(parameter P = 2) (input [7:0] v);
  sz u1 (.d(v[P:0]), .q());
endmodule
