primitive u (y, a, b);
    output y;
    input a, b;
    table
        0 ? : 0;
        1 ? : 1;
    endtable
endprimitive
module m (input a, input b, output y);
    u g (y, ~a, b);
endmodule
