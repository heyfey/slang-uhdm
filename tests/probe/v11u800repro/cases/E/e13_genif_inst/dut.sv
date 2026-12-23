module leaf;
  initial fork : lf join_any : lf
endmodule
module dut;
  if (1) begin : g
    leaf u ();
    initial fork join_none
  end
  for (genvar i = 0; i < 3; i++) begin : r
    initial fork : rf join_any : rf
    leaf w ();
  end
endmodule
