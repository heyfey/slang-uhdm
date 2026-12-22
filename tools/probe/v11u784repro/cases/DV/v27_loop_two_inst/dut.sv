// pass 784 verifier grid DV: c01's module instantiated twice with an unsized and a sized actual
module sub(output wire [7:0] out);
  function [7:0] f(input [1:0] a);
    integer i; reg [7:0] acc;
    begin
      for (i = 0; i < 3; i = i + 1) begin acc = i + a; $display("x"); end
      f = acc;
    end
  endfunction
  assign out = f(2'd1);
endmodule
module top(output wire [7:0] o1, output wire [7:0] o2);
  sub u1(.out(o1));
  sub u2(.out(o2));
endmodule
