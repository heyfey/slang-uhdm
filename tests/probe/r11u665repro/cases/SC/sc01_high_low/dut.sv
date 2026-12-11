module top();
logic [15:0] a[1:0];
logic d[$high(a)-$low(a)+1:0];
endmodule
