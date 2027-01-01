`define D 5
module m (input a, output y);
    assign #`D y = a;
endmodule
