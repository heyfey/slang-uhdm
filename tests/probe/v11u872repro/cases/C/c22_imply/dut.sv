module m(input clock);
logic c, d;
property p(x, y);
logic'(x) |-> logic'(y);
endproperty
a: assert property (@(posedge clock) p(c, d));
endmodule
