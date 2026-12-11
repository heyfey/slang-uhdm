module m();
logic [15:0] a[3:1];
logic d[$high(a):0];
endmodule
module top();
m u1();
m u2();
endmodule
