interface bus_if #(parameter int W = 4);
  logic [W-1:0] d;
  logic         v;
  modport src (output d, output v);
  modport dst (input d, input v);
endinterface
module drv (bus_if.src b, input logic [3:0] x);
  assign b.d = x;
  assign b.v = |x;
endmodule
module rcv (bus_if.dst b, output logic [3:0] y);
  assign y = b.v ? b.d : '0;
endmodule
module cell_m (input logic [1:0] a, output logic y);
  assign y = ^a;
endmodule
module top (input logic [3:0] x [3], output logic [3:0] y [3], input logic [7:0] w, output logic [3:0] p);
  bus_if #(.W(4)) b [3] ();
  for (genvar i = 0; i < 3; i++) begin : g
    drv d (.b(b[i]), .x(x[i]));
    rcv r (.b(b[i]), .y(y[i]));
  end
  cell_m c [3:0] (.a(w), .y(p));
endmodule
