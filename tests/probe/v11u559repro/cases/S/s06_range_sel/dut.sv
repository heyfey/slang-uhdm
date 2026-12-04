// part select writes
module top(output wire [7:0] out);
  function automatic [7:0] f(input [7:0] a);
    integer i; reg [7:0] v;
    begin
      v[7:4] = a[3:0];
      for (i = 0; i < 2; i = i + 1) v[3:0] = a[7:4] ^ i;
      f = v;
    end
  endfunction
  assign out = f(8'd5);
endmodule
