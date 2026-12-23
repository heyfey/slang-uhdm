module leaf #(
  parameter int W = 32,
  parameter bit U = 0
) (output logic [63:0] o);
  if (W < 64) begin : g_narrow
    if (U) begin : g_on
      assign o[W-1:0] = '1;
    end else begin : g_off
      assign o[W-1:0] = '0;
    end
    assign o[63:W] = '0;
  end else begin : g_full
    assign o = '0;
  end
endmodule
module dut #(parameter int N = 0, parameter int MW = 40) (output logic [63:0] o [6]);
  for (genvar i = 0; i < 6; i++) begin : gen_cntrs
    localparam int Cnt = i + 3;
    if (i < N) begin : gen_imp
      leaf #(
        .W(MW),
        .U(Cnt == 4)
      ) l (.o(o[i]));
    end else begin : gen_none
      assign o[i] = '0;
    end
  end
endmodule
