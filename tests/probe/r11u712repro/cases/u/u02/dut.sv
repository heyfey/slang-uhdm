parameter int UW = 3;
function int f(); f = UW; endfunction
module dut(output int o); assign o = f(); endmodule
