interface ifc; logic v; endinterface
module dut;
  if (1) begin : g
    for (genvar i = 0; i < 2; i++) begin : h
      ifc a[2]();
    end
  end
endmodule
