module ff2 #(parameter int W = 1) (input logic [W-1:0] d);
endmodule
module dut (input logic [3:0] a);
  function automatic int two(input int x); return x * 2; endfunction
  localparam int WB = two(1);
  localparam int BB = 2;
  ff2 #(.W(BB)) u (.d(a[WB +: BB]));
endmodule
