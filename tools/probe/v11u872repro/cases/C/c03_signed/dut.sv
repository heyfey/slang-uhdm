module m(input clock);
logic c;
property p(x);
signed'(x);
endproperty
a: assert property (@(posedge clock) p(c));
endmodule
