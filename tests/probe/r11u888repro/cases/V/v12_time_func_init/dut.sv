module t;
  function automatic time f();
    time x = 0;
    return x;
  endfunction
  initial $display(f());
endmodule
