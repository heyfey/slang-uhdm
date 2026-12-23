package p;
  typedef struct packed { int unsigned DLY; } hsk_t;
  typedef struct packed { hsk_t HSK; } cfg_t;
endpackage
interface bus_if #(parameter int W = 1) (input logic clk);
  import p::cfg_t;
  logic [7:0] req;
  typedef struct packed { logic [7:0] dat; } req_t;
  req_t req_s;
  cfg_t c;
endinterface
module dut (input logic clk);
  bus_if bs (.clk(clk));
endmodule
