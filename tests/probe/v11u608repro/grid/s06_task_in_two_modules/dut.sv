module a (output int o); function automatic int f(); return 1; endfunction assign o = f(); endmodule
module b (output int o); function automatic int f(); return 2; endfunction assign o = f(); endmodule
module top (output int x, y); a u(.o(x)); b v(.o(y)); a w(.o()); endmodule
