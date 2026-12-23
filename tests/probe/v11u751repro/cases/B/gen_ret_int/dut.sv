module top;
  for (genvar i = 0; i < 3; i++) begin : g
    function int f();
      return 0;
    endfunction
  end
endmodule
