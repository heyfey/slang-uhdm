module m(input clock);
logic c;
property p(x);
$past(logic'(x));
endproperty
a: assert property (@(posedge clock) p(c));
endmodule
