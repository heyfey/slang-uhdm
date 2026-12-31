module m(input clock);
logic c;
property p(bit x);
x;
endproperty
a: assert property (@(posedge clock) p(c));
endmodule
