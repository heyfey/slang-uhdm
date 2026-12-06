`timescale 1ns/1ps
module dut(output logic o);
  class C;
    typedef struct { time t; } s_t;
    s_t s = '{t: 5ns};
  endclass
  C c = new;
  assign o = 1'b0;
endmodule
