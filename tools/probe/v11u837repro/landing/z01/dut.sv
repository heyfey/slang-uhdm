// macros whose text is a string, a number, a sized literal, an expression
// and another macro, read as a parameter's default, a localparam, a
// variable's initializer and the right side of an assignment
`define S_STR "abc"
`define S_NUM 12
`define S_SIZED 8'h3c
`define S_EXPR (`S_NUM + 3)
`define S_NEST `S_STR
`define S_CAT(A, B) {A, B}
`define S_TXT(X) `"X`"
module top #(parameter P_STR = `S_STR, parameter int P_NUM = `S_NUM,
             parameter string P_TYPED = `S_NEST)
            (output logic [7:0] o, output logic [23:0] w, output int n);
  localparam L_STR = `S_NEST;
  localparam L_TXT = `S_TXT(hello);
  localparam logic [7:0] L_SIZED = `S_SIZED;
  localparam L_EXPR = `S_EXPR;
  string s = `S_STR;
  string t = `S_TXT(a b);
  assign o = `S_SIZED;
  assign w = `S_STR;
  assign n = `S_EXPR;
  logic [15:0] c;
  assign c = `S_CAT(`S_SIZED, 8'd1);
endmodule
