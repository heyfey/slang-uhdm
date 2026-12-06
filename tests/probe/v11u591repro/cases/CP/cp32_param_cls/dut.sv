`timescale 1ns/1ps
package pk;
  class C #(int N = 1);
    time t = 5ns;
  endclass
endpackage
module dut(output logic o);
  pk::C#(2) c = new;
  assign o = 1'b0;
endmodule
