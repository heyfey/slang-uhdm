interface itf #(parameter logic [3:0] W = 4'h9) (); logic [W-1:0] a; endinterface
module mid #(parameter logic [3:0] W = 4'h3) (); itf #(.W(W)) u (); endmodule
module dut (); mid #(.W(4'h5)) m (); endmodule
