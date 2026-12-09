interface itf #(parameter logic [3:0] W = 4'h9) (); logic [W-1:0] a; endinterface
module mid #(parameter int W = 3) (); itf #(.W(4'h3)) u (); endmodule
module dut (); mid m (); endmodule
