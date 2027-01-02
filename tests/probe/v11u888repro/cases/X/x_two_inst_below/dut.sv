module c;
  task tk;
  endtask
  export "DPI-C" task tk;
endmodule
module t;
  c u1();
  c u2();
endmodule
