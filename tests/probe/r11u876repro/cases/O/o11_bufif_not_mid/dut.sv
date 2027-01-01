module m (input a, input b, output y);
    bufif1 g (y, ~a, b);
endmodule
