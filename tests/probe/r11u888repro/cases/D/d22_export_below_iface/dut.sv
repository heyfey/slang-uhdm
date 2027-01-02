interface i;
  task st(input int v);
    $display(v);
  endtask
  export "DPI-C" task st;
endinterface
module t;
  i u();
endmodule
