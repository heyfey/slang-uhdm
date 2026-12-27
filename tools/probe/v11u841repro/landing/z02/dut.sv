module top #(parameter int P = 3) (
  input  logic [7:0] x,
  output logic [7:0] y0, y1, y2,
  output int         n
);
  localparam int L = P * 2;
  function automatic logic [7:0] add(input logic [7:0] a, input logic [7:0] b);
    return a + b;
  endfunction
  function automatic int pick(input int a, input int b = L);
    return a > b ? a : b;
  endfunction
  task automatic show(input int a, input logic [7:0] b);
    $display("%0d %0h", a, b);
  endtask
  assign y0 = add(x, 8'd1 + 8'd2);
  assign y1 = add(x, 8'(L));
  assign y2 = add(8'(P + 1), 8'(pick(P)));
  always_comb n = pick(L + 1, P - 1);
  initial begin
    show(L, 8'(P));
    show(pick(2, 3), add(8'd1, 8'd2));
    $display("%0d", $clog2(L) + P);
  end
endmodule
