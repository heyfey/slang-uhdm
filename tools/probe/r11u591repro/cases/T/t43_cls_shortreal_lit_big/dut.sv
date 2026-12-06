`timescale 1fs/1fs
module dut(output logic o);
  class C;
    shortreal t = 9200s;
  endclass
  C c = new;
  assign o = 1'b0;
endmodule
