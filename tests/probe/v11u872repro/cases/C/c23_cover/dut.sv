module m(input clock);
logic c;
property p(x);
logic'(x);
endproperty
cv: cover property (@(posedge clock) p(c));
as: assume property (@(posedge clock) p(c));
endmodule
