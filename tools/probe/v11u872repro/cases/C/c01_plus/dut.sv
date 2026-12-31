module m(input clock);
logic c;
property p(x);
logic'(x + 1);
endproperty
a: assert property (@(posedge clock) p(c));
endmodule
