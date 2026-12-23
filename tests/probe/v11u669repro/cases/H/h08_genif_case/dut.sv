module dut #(parameter int SEL = 1) (input logic [1:0] s, input logic [3:0] a, output logic y);
  if (SEL == 0) begin : g0
    assign y = a[0];
  end else if (SEL == 1) begin : g1
    always_comb begin
      case (s)
        2'd0: y = a[0];
        2'd1: y = a[1];
        default: y = |a[3:2];
      endcase
    end
  end else begin : g2
    assign y = ^a;
  end
endmodule
