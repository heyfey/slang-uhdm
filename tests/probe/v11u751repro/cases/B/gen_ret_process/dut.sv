module top;
  for (genvar i = 0; i < 3; i++) begin : g
    function process f();
      return null;
    endfunction
  end
endmodule
