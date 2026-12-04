// index advanced in body
module top(output wire [7:0] out);
  function automatic [7:0] f(input [7:0] a);
    integer i; integer k; reg [7:0] v;
    begin
      v = 0;
      k = 0;
      for (i = 0; i < 4; i = i + 1) begin v[k] = a[i]; k = k + 2; end
      f = v;
    end
  endfunction
  assign out = f(8'd5);
endmodule
