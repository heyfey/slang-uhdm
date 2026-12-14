interface bus_if #(parameter int DLY = 1) (input logic clk);
  typedef struct packed { logic [7:0] dat; } req_t;
  req_t req_s_dly [0:DLY];
endinterface
module dut (input logic clk);
  bus_if #(.DLY(1)) bs (.clk(clk));
  bus_if #(.DLY(1)) bm (.clk(clk));
endmodule
