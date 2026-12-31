module m(input clock);
logic c;
let l(x) = logic'(x);
a: assert property (@(posedge clock) l(c));
endmodule
