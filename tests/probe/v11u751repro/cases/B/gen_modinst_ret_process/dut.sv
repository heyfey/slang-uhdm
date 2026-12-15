module m;
  function process f();
    return null;
  endfunction
endmodule
module top;
  for (genvar i = 0; i < 3; i++) begin : g
    m u();
  end
endmodule
