module t;
  export "DPI-C" task st;
  task st(input int v);
    $display(v);
  endtask
endmodule
