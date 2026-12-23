module sub(output time t, output byte b, output shortint s, output bit q, output int i, output longint l);
//    assign t = time'(10);
   assign b = byte'(3);
//    assign s = shortint'(3);
//    assign q = bit'(3);
//    assign i = byte'(-3);
//    assign l = time'(7);
endmodule
module top(output time t, output byte b, output shortint s, output bit q, output int i, output longint l);
   sub u(.*);
   sub u2();
endmodule
