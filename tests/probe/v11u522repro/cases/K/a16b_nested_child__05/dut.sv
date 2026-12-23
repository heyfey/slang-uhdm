module sub(output logic [15:0] a, b, c, d, e, f, g, h, i, j, k);
//    assign a = byte'(3) + 1;
//    assign b = bit'(3) + 1;
//    assign c = {byte'(3), bit'(1)};
//    assign d = time'(3) + 16'd1;
//    assign e = int'(byte'(3));
   assign f = byte'(int'(3));
//    assign g = bit'(byte'(3));
//    assign h = 8'(byte'(3));
//    assign i = logic'(bit'(1));
//    assign j = (bit'(1)) ? 16'd4 : 16'd5;
endmodule
module top(output logic [15:0] a, b, c, d, e, f, g, h, i, j, k);
   sub u(.*);
endmodule
