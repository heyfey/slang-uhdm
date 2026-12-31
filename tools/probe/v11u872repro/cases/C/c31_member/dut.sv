module m(input clock);
typedef struct packed { logic f; } s_t;
s_t c;
property p(x);
logic'(x.f);
endproperty
a: assert property (@(posedge clock) p(c));
endmodule
