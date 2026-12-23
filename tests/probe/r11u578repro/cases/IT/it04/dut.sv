module dut #(parameter int N = 2, parameter int W = 8) (input logic [W-1:0] v, input logic s, output logic [N*W-1:0] o);
  if (N > 1) begin : g
    logic [N*W-1:0] vd;
    always_comb begin
      vd = '0;
      vd[s*W +: W] = v;
    end
    assign o = vd;
  end
endmodule
