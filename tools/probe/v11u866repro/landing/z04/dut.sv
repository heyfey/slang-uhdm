module known(input logic i, output logic o);
  assign o = ~i;
endmodule
module top(input logic [3:0] a, output logic [1:0] y);
  known k(.i(a[0]), .o(y[0]));
  if (1) begin: g
    ghost u(.i($unsigned(a[2:1])), .o(y[1]));
  end
endmodule
