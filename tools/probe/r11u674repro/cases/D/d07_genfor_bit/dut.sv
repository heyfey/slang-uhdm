module top (input bit [7:0] a, output bit [7:0] y [2]);
  for (genvar r = 0; r < 2; r++) begin : g
    bit [7:0] s, f;
    assign s = a;
    assign f = s;
    assign y[r] = f;
  end
endmodule
