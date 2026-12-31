module m(input clock);
logic c;
property p(x);
$rose(logic'(x));
endproperty
a: assert property (@(posedge clock) p(c));
endmodule
