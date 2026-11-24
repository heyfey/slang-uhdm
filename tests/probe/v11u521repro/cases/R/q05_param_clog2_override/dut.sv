module sub #(parameter N = 16) (output [31:0] y);
  function automatic integer lg(input integer n);
    integer t;
    if (n <= 1) t = 0;
    else t = 1 + lg(n / 2);
    return t;
  endfunction
  localparam L = lg(N);
  assign y = L;
endmodule
module dut(output [31:0] y1, output [31:0] y2);
  sub #(.N(64)) u1(.y(y1));
  sub u2(.y(y2));
endmodule
