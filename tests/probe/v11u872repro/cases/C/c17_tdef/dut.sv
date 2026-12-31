module m(input clock);
typedef logic [1:0] t_t;
logic c;
property p(x);
t_t'(x) == 2'b01;
endproperty
a: assert property (@(posedge clock) p(c));
endmodule
