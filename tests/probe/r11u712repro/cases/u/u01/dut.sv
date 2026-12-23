parameter int UW = 3;
function automatic int f(); int r; r = UW; return r; endfunction
module dut(output int o); assign o = f(); endmodule
