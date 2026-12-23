module top #(parameter int DLY = 1) (input logic clk, input logic a, output logic r);
  if (0) begin : gen_rsp
    assign r = a;
  end
  else begin : gen_dly
    if (1) begin : gen_rsp
      always @(posedge clk) r <= a;
    end
    else begin : gen_dly
      logic [DLY-1:0] q;
      assign r = q[DLY-1];
    end
  end
endmodule
