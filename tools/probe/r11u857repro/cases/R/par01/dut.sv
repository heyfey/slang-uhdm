// PARAMTS (YosysTests issue_01126): a localparam whose value is an integer
// function call; golden an int_typespec at the localparam, ours the
// function's integer_typespec
module top(input [9:0] c, output [5:0] d);
  function integer a(input integer b);
    a = b + 1;
  endfunction
  localparam f = 5;
  assign d = c[a(f)-1:0];
endmodule
