package p;
  task st(input int v);
    $display(v);
  endtask
  export "DPI-C" task st;
endpackage
module t;
endmodule
