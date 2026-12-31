module m(input clock);
logic c;
function automatic logic f(logic v); return v; endfunction
property p(x);
logic'(f(x));
endproperty
a: assert property (@(posedge clock) p(c));
endmodule
