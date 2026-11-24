module sub(output logic [15:0] a, b, c, d, e, f, g, h, i, j, k);
//    assign a = byte'(3);
//    assign b = shortint'(3);
//    assign c = int'(3);
//    assign d = longint'(3);
//    assign e = integer'(3);
   assign f = time'(3);
//    assign g = bit'(3);
//    assign h = logic'(3);
//    assign i = reg'(3);
//    assign j = signed'(3);
//    assign k = unsigned'(3);
endmodule
module top(output logic [15:0] a, b, c, d, e, f, g, h, i, j, k);
   sub u(.*);
endmodule
