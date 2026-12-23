module top;
  for (genvar i = 0; i < 3; i++) begin : g
    function void f(int q);
    endfunction
  end
endmodule
