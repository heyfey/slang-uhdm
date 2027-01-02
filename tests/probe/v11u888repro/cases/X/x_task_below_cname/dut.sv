module t;
  task tk(input int v);
  endtask
  export "DPI-C" ce = task tk;
endmodule
