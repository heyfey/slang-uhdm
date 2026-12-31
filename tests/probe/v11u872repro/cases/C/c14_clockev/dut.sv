module m(input clock);
logic c, d;
property p(x, y);
@(posedge logic'(x)) y;
endproperty
a: assert property (p(clock, d));
endmodule
