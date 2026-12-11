module top();
logic [15:0] a[1:4];
logic d[$left(a):$right(a)];
endmodule
