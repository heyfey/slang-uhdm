module sub #(parameter P = 1) (output [31:0] y);
  function integer f;
    input integer x;
    integer t;
    begin
      if (x > 2) t = 7;
      else t = 8;
      f = t;
    end
  endfunction
  localparam R = P * 2;
  genvar i;
  for (i = 0; i < f(R); i = i + 1) begin : g
    wire w;
  end
  assign y = 0;
endmodule
module dut(output [31:0] y1, output [31:0] y2);
  sub #(.P(5)) u1(.y(y1));
  sub u2(.y(y2));
endmodule
