interface ifc #(parameter int W = 4); logic [W-1:0] v; endinterface
module dut; ifc #(.W(8)) a[2](); ifc b[2](); endmodule
