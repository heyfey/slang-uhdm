module t;
  if (1) begin : g
    task tk;
    endtask
    export "DPI-C" task tk;
  end
endmodule
