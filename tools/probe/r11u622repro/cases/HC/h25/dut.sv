module ff2 #(parameter int W = 1) (input logic [W-1:0] d);
endmodule
module dut (input logic [3:0] a);
  localparam int WB = 2;
  localparam int BB = 2;
  function automatic logic [1:0] f(logic [1:0] x); return x; endfunction
  ff2 #(.W(BB)) u (.d(f(a[WB +: BB])));
endmodule
