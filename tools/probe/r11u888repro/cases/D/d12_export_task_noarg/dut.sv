module t;
  task st;
    $display(1);
  endtask
  export "DPI-C" task st;
endmodule
