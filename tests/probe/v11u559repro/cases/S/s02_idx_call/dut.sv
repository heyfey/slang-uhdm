// index a call
module top(output wire [7:0] out);
  function automatic integer g(input integer x);
    return 2*x;
  endfunction
  function automatic [7:0] f(input [7:0] a);
    integer i; reg [7:0] v;
    begin
      v = 0;
      for (i = 0; i < 4; i = i + 1) v[g(i)] = a[i];
      f = v;
    end
  endfunction
  assign out = f(8'd5);
endmodule
