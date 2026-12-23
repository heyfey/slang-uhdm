module leaf (input logic a, output logic o);
  assign o = a;
endmodule
module dut #(parameter int unsigned N = 2) (input logic [31:0] x, input logic [31:0] y, output logic [3:0] o);
  localparam int unsigned BASE = 3;
  for (genvar i = 0; i < 4; i++) begin : g
    localparam int Cnt = i + BASE;
    if (i < N) begin : gi
      leaf l (.a(x[Cnt] & ~y[Cnt]), .o(o[i]));
    end else begin : gn
      assign o[i] = 1'b0;
    end
  end
endmodule
