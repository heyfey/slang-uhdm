// two instances, different actuals
module sub #(parameter int A = 1) (output wire [3:0] out);
  function [3:0] f(input [1:0] a);
    reg [3:0] st[2];
    begin
      st[0] = 0;
      st[1] = 0;
      st[1][2] = 1'b1;
      f = st[1] ^ a;
    end
  endfunction
  assign out = f(A);
endmodule
module top(output wire [3:0] o1, output wire [3:0] o2);
  sub #(.A(1)) u1(.out(o1));
  sub #(.A(2)) u2(.out(o2));
endmodule
