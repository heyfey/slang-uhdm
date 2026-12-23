`define D $display
module dut(input logic a);
  initial `D ("x=%0d, y", a);
  logic late;
  assign late = a;
endmodule
