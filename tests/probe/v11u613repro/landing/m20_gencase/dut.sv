interface ifc; logic v; endinterface
module dut #(parameter int K = 1);
  case (K)
    1: begin : c1 ifc a[2](); end
    default: begin : cd ifc a[1](); end
  endcase
endmodule
