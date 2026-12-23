interface ifc; logic v; endinterface
module dut #(parameter bit E = 0);
  if (E) begin : g ifc a[2](); end
  else begin : h ifc a[3](); end
endmodule
