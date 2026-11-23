module top;
  int x;
  function int g(); return 3; endfunction
  if (1) begin : b
    initial x = g();
  end
endmodule
