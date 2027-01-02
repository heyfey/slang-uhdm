module t;
  function automatic time f();
    return 3;
  endfunction
  reg [63:0] x = f();
endmodule
