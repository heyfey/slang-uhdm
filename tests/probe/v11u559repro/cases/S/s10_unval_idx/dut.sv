// index a select of a local
module top(output wire [7:0] out);
  function automatic [7:0] f(input [7:0] a);
    integer i; reg [7:0] v; reg [7:0] w;
    begin
      v = 0;
      w = 0;
      for (i = 0; i < 2; i = i + 1) v[w[i]] = a[i];
      f = v;
    end
  endfunction
  assign out = f(8'd5);
endmodule
