interface bus_if #(parameter type T = logic [3:0]);
  typedef struct packed { T a; logic v; } pkt_t;
  pkt_t pkt;
endinterface
module dut(input logic [7:0] d, output logic [7:0] q);
  bus_if #(.T(logic [7:0])) b();
  assign b.pkt.a = d;
  assign b.pkt.v = 1'b1;
  assign q = b.pkt.a;
endmodule
