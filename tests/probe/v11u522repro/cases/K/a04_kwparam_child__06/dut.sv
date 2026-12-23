module sub #(parameter int P = 5) (output logic [15:0] a, b, c, d, e, f, g, h, i, j, k);
//    assign a = byte'(P);
//    assign b = shortint'(P);
//    assign c = int'(P);
//    assign d = longint'(P);
//    assign e = integer'(P);
//    assign f = time'(P);
   assign g = bit'(P);
//    assign h = logic'(P);
//    assign i = reg'(P);
//    assign j = signed'(P);
//    assign k = unsigned'(P);
endmodule
module top(output logic [15:0] a, b, c, d, e, f, g, h, i, j, k);
   sub #(.P(7)) u(.*);
endmodule
