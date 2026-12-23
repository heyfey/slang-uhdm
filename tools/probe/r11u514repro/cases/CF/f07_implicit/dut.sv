module top();
localparam a = fun(3);
function fun(int val);
  return val[0];
endfunction
endmodule
