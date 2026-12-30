module leaf(input wire i, output wire o);
  assign o = ~i;
endmodule
module top(input wire [3:0] a, input wire en, output wire [3:0] y, output wire k);
  wire [3:0] m;
  spectre u [3:0] (.i(a), .o(m), .en(en));
  spectre v (.i(m[0]), .o(undeclared_o), .en(en));
  spectre w (.i({undeclared_o, a[1]}), .o(y[0]), .en(1'b1));
  leaf l0 (.i(undeclared_o), .o(k));
  assign y[3:1] = m[3:1];
endmodule
