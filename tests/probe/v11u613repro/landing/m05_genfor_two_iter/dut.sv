interface ifc; logic v; endinterface
module dut;
  for (genvar i = 0; i < 2; i++) begin : g
    ifc a[2]();
  end
endmodule
