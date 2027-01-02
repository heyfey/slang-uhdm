module t;
  task st(input int v);
    $display(v);
  endtask
  function int g(input int a);
    return a;
  endfunction
  export "DPI-C" task st;
  function int h(input int a);
    return a;
  endfunction
endmodule
