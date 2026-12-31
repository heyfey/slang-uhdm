module m(input clock);
logic c, d;
property p(x, y);
logic'(x ? y : 1'b0);
endproperty
a: assert property (@(posedge clock) p(c, d));
endmodule
