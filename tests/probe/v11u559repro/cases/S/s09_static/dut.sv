// static function, packed root
module top(output wire [7:0] out);
  function [7:0] f(input [7:0] a);
    integer i; reg [7:0] v;
    begin
      v = 0;
      for (i = 0; i < 8; i = i + 1) v[i] = a[7-i];
      f = v;
    end
  endfunction
  assign out = f(8'd5);
endmodule
