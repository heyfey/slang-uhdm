module leaf (input logic [3:0] a [2], output logic [3:0] o);
  assign o = a[0] ^ a[1];
endmodule
module dut (input logic [3:0] x, output logic [3:0] y [3], output logic [3:0] z [3], output logic [3:0] w);
  for (genvar g = 0; g < 3; g++) begin : gg
    wire [3:0] arr [2];
    wire [3:0] sq [2][2];
    tri [3:0] tr [2];
    logic [3:0] v [2];
    assign arr[0] = x;
    assign arr[1] = ~x;
    assign sq = '{'{x, x}, '{~x, ~x}};
    assign tr = arr;
    assign v = g == 0 ? arr : tr;
    leaf l (.a(arr), .o(z[g]));
    if (g < 2) begin : inner
      wire [3:0] loc [2];
      assign loc = arr;
      assign y[g] = loc[1] ^ sq[1][0];
    end else begin : inner
      logic [3:0] t;
      always_comb t = arr[0] ^ v[1];
      assign y[g] = t;
    end
  end
  assign w = gg[0].arr[1] ^ gg[2].tr[0];
endmodule
module top (input logic [3:0] x, output logic [3:0] y0 [3], output logic [3:0] z0 [3], output logic [3:0] w0,
    output logic [3:0] y1 [3], output logic [3:0] z1 [3], output logic [3:0] w1);
  dut d0 (x, y0, z0, w0);
  dut d1 (~x, y1, z1, w1);
endmodule
