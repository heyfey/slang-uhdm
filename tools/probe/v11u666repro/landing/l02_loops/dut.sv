module top(input logic [3:0] a, output logic [3:0] o);
  logic [3:0] m [2];
  assign m[0] = a;
  assign m[1] = ~a;
  always_comb begin
    o = 4'd0;
    l1: for (int i = 0; i < 4; i++) o = o + a[i];
    l2: foreach (m[j]) o = o ^ m[j];
    l3: repeat (2) o = o + 4'd1;
    l4: while (o > 4'd9) o = o - 4'd1;
  end
endmodule
