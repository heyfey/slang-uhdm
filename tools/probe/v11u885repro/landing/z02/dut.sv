// landing 885 z02: subroutine formals declared in the body, and calls of functions with several return types
module dut (input [7:0] a, input [3:0] b, output [7:0] y, output [3:0] n, output signed [15:0] s, output o);
  typedef logic [3:0] nib_t;
  function [3:0] narrow;
    input [7:0] x;
    narrow = x[3:0];
  endfunction
  function nib_t swap;
    input [3:0] v;
    reg [1:0] t;
    begin
      t = v[1:0];
      swap = {t, v[3:2]};
    end
  endfunction
  function signed [15:0] wide(input signed [7:0] p, input integer k);
    wide = p * k;
  endfunction
  function bit_of;
    input [7:0] x;
    input [2:0] i;
    bit_of = x[i];
  endfunction
  function integer cnt(input [7:0] x);
    integer j;
    begin
      cnt = 0;
      for (j = 0; j < 8; j = j + 1) cnt = cnt + x[j];
    end
  endfunction
  localparam [3:0] C = narrow(8'hA5);
  localparam integer N = cnt(8'h0F);
  assign n = narrow(a) ^ C;
  assign y = {swap(b), swap(narrow(a))};
  assign s = wide(a, N);
  assign o = bit_of(a, b[2:0]);
endmodule
