module top();
localparam a = fun(3);
function logic [7:0] fun(int val);
  return val + 1;
endfunction
endmodule
