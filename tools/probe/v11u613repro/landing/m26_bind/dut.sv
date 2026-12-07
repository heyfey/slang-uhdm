interface ifc; logic v; endinterface
module holder; ifc a[2](); endmodule
module tgt; endmodule
module dut; tgt t(); bind tgt holder h(); endmodule
