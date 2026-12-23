interface intf;
  logic [3:0] a;
  logic [3:0] b;
  modport mp (input a, output b);
endinterface
module m (interface bus, input logic [3:0] x, output logic [3:0] y);
  assign bus.b = x;
  assign y = bus.a;
endmodule
module top (input logic [3:0] x, output logic [3:0] y [2]);
  for (genvar k = 0; k < 2; k++) begin : g
    intf i ();
    assign i.a = x;
    m u (.bus(i), .x(x), .y(y[k]));
  end
endmodule
