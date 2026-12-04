// indexed part select in a loop
module top(output wire [7:0] out);
  function automatic [7:0] f(input [7:0] a);
    integer i; reg [7:0] v;
    begin
      for (i = 0; i < 2; i = i + 1) v[i*4 +: 4] = a[3:0] + i;
      f = v;
    end
  endfunction
  assign out = f(8'd5);
endmodule
