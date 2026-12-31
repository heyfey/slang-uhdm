module m(input clock);
logic c;
property p(x);
const'(x);
endproperty
a: assert property (@(posedge clock) p(c));
endmodule
