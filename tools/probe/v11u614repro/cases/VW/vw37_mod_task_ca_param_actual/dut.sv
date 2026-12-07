module top(output int y);
  parameter logic [7:0] PP = 8'd17;
  function int f(bit [3:0] dg, logic [3:0] lg);
    return dg + lg;
  endfunction
  assign y = f(PP, PP);
endmodule
