module m(input clock);
logic c, d;
property p(x, y);
@(posedge clock) disable iff (logic'(x)) y;
endproperty
a: assert property (p(c, d));
endmodule
