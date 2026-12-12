package pk;
  typedef logic [7:0] byte_t;
  typedef logic [2:0] tag_t;
endpackage
interface bus_if import pk::*; #(parameter int D = 2) (input logic clk);
  typedef logic [3:0] loc_t;
  byte_t data [D];
  tag_t tag [D][2];
  loc_t lv [D];
  byte_t single;
  logic [7:0] raw [D];
  modport src (output data, output tag, output lv, output single, output raw);
  modport dst (input data, input tag, input lv, input single, input raw);
endinterface
module drv (bus_if.src b, input logic [7:0] v);
  assign b.data[0] = v;
  assign b.data[1] = ~v;
  assign b.tag[0][0] = v[2:0];
  assign b.tag[1][1] = v[5:3];
  assign b.lv[0] = v[3:0];
  assign b.single = v;
  assign b.raw[0] = v;
endmodule
module snk (bus_if.dst b, output logic [7:0] o);
  assign o = b.data[0] ^ b.data[1] ^ {5'b0, b.tag[0][0]} ^ {4'b0, b.lv[0]} ^ b.single ^ b.raw[0];
endmodule
module mid (bus_if b, output logic [7:0] o);
  assign o = b.data[1] + {5'b0, b.tag[1][1]};
endmodule
module top (input logic clk, input logic [7:0] v, output logic [7:0] o0, output logic [7:0] o1, output logic [7:0] o2, output logic [7:0] o3);
  bus_if i0 (.clk(clk));
  bus_if #(.D(3)) i1 (.clk(clk));
  bus_if arr [2] (.clk(clk));
  drv d0 (.b(i0.src), .v(v));
  snk s0 (.b(i0.dst), .o(o0));
  drv d1 (.b(i1), .v(~v));
  snk s1 (.b(i1), .o(o1));
  mid m1 (.b(i1), .o(o2));
  drv d2 (.b(arr[0]), .v(v));
  drv d3 (.b(arr[1]), .v(v));
  snk s2 (.b(arr[1]), .o(o3));
endmodule
