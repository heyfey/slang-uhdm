module m(input clock);
logic c;
property q(y);
y;
endproperty
property p(x);
q(logic'(x));
endproperty
a: assert property (@(posedge clock) p(c));
endmodule
