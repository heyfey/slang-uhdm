interface itf #(parameter logic [3:0] W = 4'h9) (); logic [W-1:0] a; endinterface
module mid #(parameter logic [3:0] W = 4'h3) (); itf #(.W(W + 4'h0)) u (); endmodule
module dut (); mid m (); endmodule
