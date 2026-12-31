module m(input clock);
logic c, d;
property p(x, y);
logic'(x & y);
endproperty
a: assert property (@(posedge clock) p(c, d));
endmodule
