interface bus_if #(parameter int DLY = 1) (input logic clk);
  typedef struct packed { logic [7:0] dat; } req_t;
  req_t a [0:DLY];
  modport man (input a);
endinterface
module rr (bus_if.man man, output logic [7:0] o);
  assign o = man.a[0].dat;
endmodule
module dut (input logic clk, output logic [7:0] o);
  bus_if #(.DLY(1)) bs (.clk(clk));
  bus_if #(.DLY(0)) bm (.clk(clk));
  rr u (.man(bm), .o(o));
endmodule
