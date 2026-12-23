interface ifc; logic v; endinterface
interface top_if; ifc inner[2](); endinterface
module dut; top_if t(); ifc a[2](); endmodule
