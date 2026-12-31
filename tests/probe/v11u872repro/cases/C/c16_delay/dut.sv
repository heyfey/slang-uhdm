module m(input clock);
logic c;
property p(x);
##1 logic'(x);
endproperty
a: assert property (@(posedge clock) p(c));
endmodule
