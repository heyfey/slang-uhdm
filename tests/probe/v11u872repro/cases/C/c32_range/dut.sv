module m(input clock);
logic [3:0] c;
property p(x);
logic'(x[1:0]) == 1'b1;
endproperty
a: assert property (@(posedge clock) p(c));
endmodule
