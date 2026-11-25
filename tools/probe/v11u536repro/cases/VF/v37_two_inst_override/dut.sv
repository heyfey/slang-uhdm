module sub #(parameter int W = 4)(input logic [W-1:0] a, output logic [W-1:0] y);
  function automatic logic [W-1:0] f(logic [W-1:0] x);
    localparam logic [W-1:0] M = '1;
    localparam int K = W - 1;
    return x ^ M ^ K;
  endfunction
  assign y = f(a);
endmodule
module top(input logic [7:0] a, output logic [7:0] y, output logic [3:0] z);
  sub #(.W(8)) u8(.a(a), .y(y));
  sub u4(.a(a[3:0]), .y(z));
endmodule
