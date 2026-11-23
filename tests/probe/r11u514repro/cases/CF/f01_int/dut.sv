module top();
localparam a = fun(3);
function int fun(int val);
  return val + 1;
endfunction
endmodule
