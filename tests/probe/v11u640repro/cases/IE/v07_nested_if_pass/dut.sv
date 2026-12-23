interface inner #(parameter int W = 99) (); logic [W-1:0] a; endinterface
interface outer #(parameter int W = 8) (); inner #(.W(W)) u (); endinterface
module dut (); outer #(12) o (); endmodule
