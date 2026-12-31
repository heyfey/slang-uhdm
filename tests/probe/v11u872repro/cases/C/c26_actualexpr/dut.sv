module m(input clock);
logic c, d;
property p(x);
logic'(x);
endproperty
a: assert property (@(posedge clock) p(c & d));
endmodule
