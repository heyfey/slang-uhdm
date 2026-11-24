module sub #(parameter P = 1, parameter Q = 2) (output [31:0] y);
  function integer g;
    input integer x;
    input integer z;
    integer t;
    begin
      if (x > z) t = 3;
      else t = 4;
      g = t;
    end
  endfunction
  localparam L = g(P * 2, Q);
  assign y = L;
endmodule
module dut(output [31:0] y1, output [31:0] y2);
  sub #(.P(5), .Q(1)) u1(.y(y1));
  sub #(.Q(9)) u2(.y(y2));
endmodule
