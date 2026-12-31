module m(input clock);
logic c, d;
property p(x, y);
logic [1:0]'({x, y}) == 2'b01;
endproperty
a: assert property (@(posedge clock) p(c, d));
endmodule
