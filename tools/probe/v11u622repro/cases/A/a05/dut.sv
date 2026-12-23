module ff2 #(parameter int W = 1) (input logic [W-1:0] d);
endmodule
module dut #(parameter type T = logic [1:0]) (input logic [3:0] a);
  ff2 #(.W(2)) u (.d(a[$bits(T) +: 2]));
endmodule
