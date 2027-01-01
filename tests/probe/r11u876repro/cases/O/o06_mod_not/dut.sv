module s (input a, input b, output y);
    assign y = a | b;
endmodule
module m (input a, input b, output y);
    s g (y, ~a, b);
endmodule
