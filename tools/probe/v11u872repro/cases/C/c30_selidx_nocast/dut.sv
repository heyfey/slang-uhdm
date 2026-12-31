module m(input clock);
logic [3:0] v;
logic [1:0] c;
property p(x);
v[x];
endproperty
a: assert property (@(posedge clock) p(c));
endmodule
