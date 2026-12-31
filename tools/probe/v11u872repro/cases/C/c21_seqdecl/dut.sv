module m(input clock);
logic c;
sequence s(x);
logic'(x) ##1 1'b1;
endsequence
property p(y);
s(y);
endproperty
a: assert property (@(posedge clock) p(c));
endmodule
