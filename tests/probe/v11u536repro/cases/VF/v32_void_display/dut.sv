module top;
  function void show(int x);
    localparam int A = 7;
    $display("%0d %0d", x, A);
  endfunction
  initial show(3);
endmodule
