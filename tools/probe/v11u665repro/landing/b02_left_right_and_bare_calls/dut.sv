module top(output logic o);
  logic [3:0] a [5:2];
  logic [$left(a):$right(a)] x;
  logic [$left(a):0] y;
  logic z [$right(a) + 1];
  assign o = 1'b0;
endmodule
