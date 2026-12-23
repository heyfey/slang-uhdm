module dut ();
  localparam int K = 1;
  if (0) begin : a
  end else begin
    case (K)
      1: begin : b
        logic w;
      end
      default: begin : d
        logic v;
      end
    endcase
  end
endmodule
