module m(input clock);
logic c;
property p(x);
2'(x) == 2'b01;
endproperty
a: assert property (@(posedge clock) p(c));
endmodule
