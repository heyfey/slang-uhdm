module sub(output logic [15:0] a, b, c, d, e, f, g, h, i, j, k);
//    assign a = bit'(2);
//    assign b = bit'(0);
//    assign c = bit'(32'hFFFF_FFFF);
//    assign d = bit'(4'b1x01);
//    assign e = bit'(4'b1x00);
//    assign f = bit'(1'b1);
   assign g = bit'('1);
//    assign h = bit'(-3);
//    assign i = bit'(64'hFFFF_FFFF_FFFF_FFFF);
//    assign j = byte'(8'hff);
//    assign k = time'(64'd10);
endmodule
module top(output logic [15:0] a, b, c, d, e, f, g, h, i, j, k);
   sub u(.*);
endmodule
