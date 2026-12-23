package p;
  typedef struct packed { int unsigned DLY; } hsk_t;
  typedef struct packed { hsk_t HSK; } cfg_t;
endpackage
interface bus_if import p::*; #(parameter int W = 1) (input logic clk);
  typedef struct packed { logic [7:0] dat; } z_t;
  typedef struct packed { logic [3:0] dat; } b_t;
  typedef logic [2:0] d_t;
  z_t zs;
  b_t bs;
  d_t ds;
  cfg_t c;
endinterface
module dut (input logic clk);
  bus_if bs (.clk(clk));
endmodule
