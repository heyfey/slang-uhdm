interface ifc #(parameter type T = logic); T v; endinterface
module mid #(parameter type U = logic [3:0]); ifc #(.T(U)) a[2](); endmodule
module dut; mid u(); mid #(.U(logic [7:0])) w(); endmodule
