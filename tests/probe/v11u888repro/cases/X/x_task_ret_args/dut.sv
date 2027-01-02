module t;
  task tk(input int a, output bit [3:0] b);
    b = a;
  endtask
  export "DPI-C" task tk;
endmodule
