package p;
  typedef struct packed { int unsigned DLY; } hsk_t;
  typedef struct packed { hsk_t HSK; } cfg_t;
endpackage
interface bus_if import p::*; #(parameter int W = 1) (input logic clk);
  typedef logic [W-1:0] z_t;
  typedef struct packed { logic [7:0] dat; } req_t;
  req_t req_s;
  z_t zz;
  cfg_t c;
endinterface
module dut (input logic clk);
  bus_if bs (.clk(clk));
  bus_if #(.W(3)) bm (.clk(clk));
  for (genvar i = 0; i < 3; i++) begin : g
    bus_if #(.W(i + 1)) bg (.clk(clk));
  end
endmodule
