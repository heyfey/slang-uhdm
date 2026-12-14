module top (output logic [31:0] o);
  export "DPI-C" task t;
  task automatic t(output bit [7:0] val);
    val = 0;
  endtask
  assign o = '1;
endmodule
