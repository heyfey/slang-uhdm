module top(input logic [7:0] a, input logic [7:0] b, output logic [7:0] o);
  assign o = f(a, b);
  function automatic logic [7:0] f(input logic [7:0] x, input logic [7:0] y);
    begin
      logic [7:0] t;
      t = 8'd5;
      return t & x & y;
    end
  endfunction
endmodule
