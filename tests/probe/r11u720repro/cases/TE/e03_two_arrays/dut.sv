interface bus_if (input logic clk);
  typedef struct packed { logic [7:0] dat; } req_t;
  req_t a [0:1];
  logic [3:0] x;
  req_t b [0:2];
endinterface
module dut (input logic clk);
  bus_if bs (.clk(clk));
endmodule
