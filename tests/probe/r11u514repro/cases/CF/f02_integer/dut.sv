module top();
localparam a = fun(3);
function integer fun(input [31:0] val);
  fun = val + 1;
endfunction
endmodule
