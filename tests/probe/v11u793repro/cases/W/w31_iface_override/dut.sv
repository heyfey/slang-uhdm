interface ifc #(parameter P = 32);
  logic a;
endinterface
module dut;
  ifc #(.P($unsigned(-3))) i();
endmodule
