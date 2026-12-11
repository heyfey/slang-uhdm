module top();
logic [15:0] a[0:3];
logic d[$high(a):$low(a)];
endmodule
