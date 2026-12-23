package q;
  localparam int P = 5;
endpackage
package t;
  task automatic tk(output int o);
    o = q::P;
  endtask
endpackage
module dut (output int a);
  assign a = 1;
endmodule
