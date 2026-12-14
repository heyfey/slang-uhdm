package p;
  typedef struct packed { logic [7:0] dat; } req_t;
endpackage
interface bus_if (input logic clk);
  p::req_t a [0:1];
endinterface
module dut (input logic clk);
  bus_if bs (.clk(clk));
endmodule
