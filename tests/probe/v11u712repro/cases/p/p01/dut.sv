module dut(output int o);
parameter int UW = 3;
function int f(); f = UW; endfunction
assign o = f(); endmodule
