module t;
  task st(input int v);
    $display(v);
  endtask
  export "DPI-C" cst = task st;
endmodule
