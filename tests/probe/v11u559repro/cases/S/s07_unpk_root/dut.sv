// unpacked element writes
module top(output wire [7:0] out);
  function automatic [7:0] f(input [7:0] a);
    integer i; reg [7:0] t[4];
    begin
      for (i = 0; i < 4; i = i + 1) t[i] = a + i;
      f = t[1] ^ t[3];
    end
  endfunction
  assign out = f(8'd5);
endmodule
