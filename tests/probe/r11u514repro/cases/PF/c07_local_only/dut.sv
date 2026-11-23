module top;
  int x;
  if (1) begin : b
    initial x = h();
    function int h(); return 2; endfunction
  end
endmodule
