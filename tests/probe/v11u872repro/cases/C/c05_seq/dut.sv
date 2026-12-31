module m(input clock);
logic c;
sequence s(x);
logic'(x);
endsequence
a: assert property (@(posedge clock) s(c));
endmodule
