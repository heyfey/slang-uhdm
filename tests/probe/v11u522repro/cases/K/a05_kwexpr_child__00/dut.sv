module sub(output logic [15:0] a, b, c, d, e, f, g, h, i, j, k);
   assign a = byte'(2+5);
//    assign b = shortint'(2+5);
//    assign c = int'(2+5);
//    assign d = longint'(2+5);
//    assign e = integer'(2+5);
//    assign f = time'(2+5);
//    assign g = bit'(2+5);
//    assign h = logic'(2+5);
//    assign i = reg'(2+5);
//    assign j = signed'(2+5);
//    assign k = unsigned'(2+5);
endmodule
module top(output logic [15:0] a, b, c, d, e, f, g, h, i, j, k);
   sub u(.*);
endmodule
