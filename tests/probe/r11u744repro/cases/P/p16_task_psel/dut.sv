package q;
  task t(output int h);
    bit [31:0] crc1;
    crc1 = 5;
    h = crc1[7:0];
  endtask
endpackage
package r;
  import q::*;
endpackage
module top; endmodule
