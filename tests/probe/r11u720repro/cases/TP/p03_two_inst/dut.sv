interface bus_if (input logic clk);
  logic [7:0] req;
  typedef struct packed { logic [7:0] dat; } req_t;
  req_t req_s_dly;
  assign req_s_dly = '{dat: req};
endinterface
module dut (input logic clk, input logic [7:0] a);
  bus_if bs (.clk(clk));
  bus_if bm (.clk(clk));
  assign bs.req = a;
  assign bm.req = ~a;
endmodule
