module top();
function int fun(int val);
  return val + 1;
endfunction
localparam a = fun(3);
endmodule
