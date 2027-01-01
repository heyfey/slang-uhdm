module t(input logic [7:0] a, output logic [7:0] y);
  logic [7:0] r;
  task automatic t1(input logic [7:0] x);
    bit signed [7:0] d [];
    d = new[1];
    d[0] = x;
    r = d[0];
  endtask
  initial t1(a);
  assign y = r;
endmodule
